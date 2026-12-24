from __future__ import annotations

from dataclasses import dataclass
import json
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
from typing import Any, Callable, Mapping

from ...application.ports.realizer import RealizationResult, RealizedUnit
from ...application.ports.runtime_catalog import RuntimeSetDescriptor
from ...domain.errors import SemantikArchitectError
from ...domain.language.language_plan import LanguagePlan
from ...domain.language.lexical import LexicalBindingSet

_MATH_OPERATION = "math.informalize_formula"
_SAFE_IDENT = re.compile(r"[^A-Za-z0-9_]")


def _ident(text: str, *, prefix: str = "mk") -> str:
    local = text.rsplit(":", 1)[-1].rsplit("/", 1)[-1].rsplit("#", 1)[-1]
    local = _SAFE_IDENT.sub("_", local)
    if not local or not local[0].isalpha():
        local = f"{prefix}_{local}"
    return local


@dataclass(frozen=True, slots=True)
class InformathConfig:
    executable: str
    version: str
    language_codes: Mapping[str, str]
    base_args: tuple[str, ...]
    pure_args: tuple[str, ...]
    natural_args: tuple[str, ...]
    timeout_seconds: float = 20.0
    informath_root: str | None = None
    symbol_registry_path: Path | None = None
    native_context: Mapping[str, Any] | None = None


class MathKristalDeduktiEncoder:
    """Encode Formula IR as a small Dedukti fragment + Informath symbol table.

    The encoder is intentionally structural. Natural-language wording lives in
    the versioned symbol registry and Informath/GF, never in the Formula IR.
    """

    BUILTIN_QUANTIFIERS = {"forall": "forall", "exists": "exists"}

    def __init__(self, registry: Mapping[str, Any] | None = None) -> None:
        self.registry = dict(registry or {})
        self.symbols = dict(self.registry.get("symbols") or {})

    def _symbol(self, ref: str) -> dict[str, Any]:
        raw = self.symbols.get(ref)
        if not isinstance(raw, Mapping):
            raise SemantikArchitectError(
                "SA-MATH-002",
                f"No Informath symbol mapping for {ref}",
                details={"semantic_ref": ref},
            )
        out = dict(raw)
        out.setdefault("dedukti_id", _ident(ref))
        return out

    @staticmethod
    def _literal(node: Mapping[str, Any]) -> str:
        typ = node["literal_type"]
        value = node["value"]
        if typ == "integer":
            return str(int(value))
        if typ == "boolean":
            return "true" if bool(value) else "false"
        # Non-integer literals are represented by stable identifiers; their
        # verbalization requires an explicit registry entry in a future profile.
        return _ident(f"literal_{typ}_{value}", prefix="lit")

    def encode(self, formula: Mapping[str, Any]) -> tuple[str, str]:
        """Legacy inline document rendering; preserve existing callers."""
        prelude, statement, table = self.encode_parts(formula)
        return prelude + statement + "\n", table

    def encode_parts(self, formula: Mapping[str, Any], *, dependency_order: bool = False) -> tuple[str, str, str]:
        """Separate formal declarations from the selected proposition."""
        nodes = {str(n["id"]): dict(n) for n in formula.get("nodes", ())}
        root = str(formula.get("root") or "")
        if root not in nodes:
            raise SemantikArchitectError("SA-MATH-002", "Formula IR root does not resolve")
        variable_names: dict[str, str] = {}
        used: set[str] = set()
        def var_name(nid: str) -> str:
            if nid in variable_names:
                return variable_names[nid]
            candidate = _ident(nid.split(":", 1)[-1], prefix="v")
            base = candidate
            i = 2
            while candidate in used:
                candidate = f"{base}_{i}"; i += 1
            used.add(candidate); variable_names[nid] = candidate
            return candidate

        referenced: dict[str, dict[str, Any]] = {}
        def term(nid: str) -> str:
            node = nodes[nid]; kind = node["kind"]
            if kind == "variable":
                return var_name(nid)
            if kind == "referent":
                sym = self._symbol(str(node["ref"])); referenced[str(node["ref"])] = sym
                return str(sym["dedukti_id"])
            if kind == "literal":
                return self._literal(node)
            if kind in {"apply", "operation", "relation"}:
                key = {"apply":"function_ref", "operation":"operator_ref", "relation":"relation_ref"}[kind]
                ref = str(node[key]); sym = self._symbol(ref); referenced[ref] = sym
                args = " ".join(term(str(x)) for x in node["arguments"])
                return f"({sym['dedukti_id']} {args})"
            if kind == "quantifier":
                q = self.BUILTIN_QUANTIFIERS[str(node["quantifier"])]
                vid = str(node["variable_id"]); v = nodes[vid]
                domain_ref = v.get("domain_ref")
                if not domain_ref:
                    raise SemantikArchitectError("SA-MATH-002", "Quantified variable requires domain_ref for Informath projection", details={"variable_id": vid})
                ds = self._symbol(str(domain_ref)); referenced[str(domain_ref)] = ds
                return f"({q} {ds['dedukti_id']} ({var_name(vid)} => {term(str(node['body_id']))}))"
            raise SemantikArchitectError("SA-MATH-002", f"Informath encoder does not yet support Formula IR node kind {kind}")

        body = term(root)
        declaration = f"mathkristal_statement : Proof {body}.\n"
        prelude: list[str] = []
        table: list[str] = []
        if dependency_order:
            ordered: list[tuple[str, dict[str, Any]]] = []
            visiting: set[str] = set()
            visited: set[str] = set()

            def visit(ref: str) -> None:
                if ref in visited:
                    return
                if ref in visiting:
                    raise SemantikArchitectError("SA-MATH-002", "Cyclic Dedukti symbol dependency", details={"semantic_ref": ref})
                visiting.add(ref)
                sym = self._symbol(ref)
                deps = sym.get("dedukti_dependencies")
                if not isinstance(deps, list) or not all(isinstance(dep, str) for dep in deps) or len(set(deps)) != len(deps):
                    raise SemantikArchitectError("SA-MATH-002", "Explicit unique Dedukti symbol dependencies required", details={"semantic_ref": ref})
                for dep in sorted(deps):
                    visit(dep)
                visiting.remove(ref)
                visited.add(ref)
                ordered.append((ref, sym))

            for ref in sorted(referenced):
                visit(ref)
            if len({sym["dedukti_id"] for _, sym in ordered}) != len(ordered):
                raise SemantikArchitectError("SA-MATH-002", "Duplicate Dedukti symbol identifier")
        else:
            ordered = sorted(referenced.items())

        for ref, sym in ordered:
            did = str(sym["dedukti_id"])
            decl = sym.get("dedukti_declaration")
            if decl:
                prelude.append(str(decl).rstrip(".") + ".")
            mapping = sym.get("gf_mapping") or sym.get("verbal_template")
            if mapping:
                table.append(f"{did} : {mapping}")
        context = "\n".join(prelude) + ("\n" if prelude else "")
        symbol_table = "\n".join(table) + ("\n" if table else "")
        return context, declaration, symbol_table


Runner = Callable[[list[str], str, Mapping[str, str], float], str]


def _default_runner(args: list[str], source: str, env: Mapping[str, str], timeout: float) -> str:
    proc = subprocess.run(args, input=source, text=True, capture_output=True, env=dict(env), timeout=timeout, check=False)
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.strip() or f"Informath exited with {proc.returncode}")
    return proc.stdout.strip()


class InformathMathRealizer:
    """RealizerPort adapter for MathCore/Informath-backed mathematical language.

    The adapter invokes a pinned external Informath runtime. If the executable,
    config, language, symbol mapping, or output is unavailable it fails closed.
    """

    def __init__(self, runner: Runner = _default_runner) -> None:
        self._runner = runner
        self._config_cache: dict[str, InformathConfig] = {}
        self._registry_cache: dict[str, Mapping[str, Any]] = {}

    @staticmethod
    def _artifact(runtime: RuntimeSetDescriptor, prefix: str):
        matches = [a for a in runtime.artifacts if a.artifact_type == "other" and a.artifact_id.startswith(prefix)]
        if len(matches) != 1 or matches[0].path is None:
            raise SemantikArchitectError("SA-MATH-003", f"RuntimeSet requires exactly one {prefix} artifact", runtime_set_id=runtime.runtime_set_id, details={"found":[a.artifact_id for a in matches]})
        return matches[0]

    def _config(self, runtime: RuntimeSetDescriptor) -> InformathConfig:
        if runtime.runtime_set_id in self._config_cache:
            return self._config_cache[runtime.runtime_set_id]
        art = self._artifact(runtime, "informath-config")
        try:
            raw = json.loads(art.path.read_text(encoding="utf-8"))
            version = raw.get("schema_version")
            if version not in {"1.0", "1.1"}:
                raise ValueError("unsupported Informath config schema")
            native_context = raw.get("native_context")
            if version == "1.1":
                if not isinstance(native_context, dict):
                    raise ValueError("native context identity required")
                required = {"share/baseconstants.dk", "share/baseconstants.dkgf",
                            "share/InformathEng.pgf", "share/InformathFull.pgf"}
                root_files = native_context.get("root_files")
                if set(native_context) != {"executable_sha256", "root_files", "source_commit"} or not isinstance(root_files, dict) or set(root_files) != required:
                    raise ValueError("incomplete native context identity")
                if not all(isinstance(h, str) and re.fullmatch(r"[a-f0-9]{64}", h) for h in [native_context["executable_sha256"], *root_files.values()]):
                    raise ValueError("invalid native context hash")
                if not isinstance(native_context["source_commit"], str) or not re.fullmatch(r"[a-f0-9]{40}", native_context["source_commit"]):
                    raise ValueError("invalid upstream source commit")
                if raw.get("informath_version") != "0.4" or raw.get("base_args") or raw.get("pure_args") or raw.get("natural_args") != ["-variations", "-synonyms=1", "-symbolics=0"]:
                    raise ValueError("unsupported native context arguments")
            elif native_context is not None:
                raise ValueError("native context requires config schema 1.1")
            cfg = InformathConfig(
                executable=str(raw.get("executable") or "RunInformath"),
                version=str(raw["informath_version"]),
                language_codes={str(k):str(v) for k,v in dict(raw.get("language_codes") or {}).items()},
                base_args=tuple(str(x) for x in raw.get("base_args", ())),
                pure_args=tuple(str(x) for x in raw.get("pure_args", ())),
                natural_args=tuple(str(x) for x in raw.get("natural_args", ())),
                timeout_seconds=float(raw.get("timeout_seconds", 20.0)),
                informath_root=raw.get("informath_root"),
                native_context=native_context,
            )
        except Exception as exc:
            raise SemantikArchitectError("SA-MATH-003", "Informath runtime config is invalid", runtime_set_id=runtime.runtime_set_id, details={"error":str(exc)}) from exc
        self._config_cache[runtime.runtime_set_id] = cfg
        return cfg

    def _registry(self, runtime: RuntimeSetDescriptor) -> Mapping[str, Any]:
        if runtime.runtime_set_id in self._registry_cache:
            return self._registry_cache[runtime.runtime_set_id]
        art = self._artifact(runtime, "math-symbol-registry")
        try:
            raw = json.loads(art.path.read_text(encoding="utf-8"))
            if raw.get("schema_version") not in {"1.0", "1.1"}:
                raise ValueError("unsupported math symbol registry schema")
        except Exception as exc:
            raise SemantikArchitectError("SA-MATH-003", "Math symbol registry is invalid", runtime_set_id=runtime.runtime_set_id, details={"error":str(exc)}) from exc
        self._registry_cache[runtime.runtime_set_id] = raw
        return raw

    @staticmethod
    def _native_context(cfg: InformathConfig, env: Mapping[str, str], code: str) -> tuple[Path, Path, Path]:
        """Resolve and verify the installed official runtime; no download or fallback."""
        identity = cfg.native_context
        if identity is None:
            raise ValueError("native context identity missing")
        root_name = env.get("INFORMATH_ROOT")
        exe_name = shutil.which(cfg.executable, path=env.get("PATH"))
        if not root_name or not exe_name:
            raise ValueError("native Informath executable or INFORMATH_ROOT missing")
        root, executable = Path(root_name).resolve(), Path(exe_name).resolve()
        for path, expected in [(executable, identity["executable_sha256"]), *((root / key, digest) for key, digest in identity["root_files"].items())]:
            if not path.is_file():
                raise ValueError(f"pinned Informath file missing: {path}")
            with path.open("rb") as stream:
                actual = hashlib.file_digest(stream, "sha256").hexdigest()
            if actual != expected:
                raise ValueError(f"pinned Informath file hash mismatch: {path}")
        grammar = root / "share" / ("InformathEng.pgf" if code == "Eng" else "InformathFull.pgf")
        return executable, root / "share/baseconstants.dk", grammar

    def supports(self, plan: LanguagePlan) -> bool:
        return any(u.operation_id == _MATH_OPERATION for u in plan.units)

    def realize(self, plan: LanguagePlan, bindings: LexicalBindingSet, runtime: RuntimeSetDescriptor) -> RealizationResult:
        cfg = self._config(runtime)
        code = cfg.language_codes.get(plan.language)
        if not code:
            raise SemantikArchitectError("SA-MATH-003", f"Informath language mapping unavailable: {plan.language}", runtime_set_id=runtime.runtime_set_id)
        registry = self._registry(runtime)
        if cfg.native_context is not None and runtime.status != "CANDIDATE":
            raise SemantikArchitectError("SA-MATH-003", "Native context is candidate-only pending release admission", runtime_set_id=runtime.runtime_set_id)
        if cfg.native_context is not None and registry.get("schema_version") != "1.1":
            raise SemantikArchitectError("SA-MATH-003", "Native context requires a dependency-ordered registry", runtime_set_id=runtime.runtime_set_id)
        encoder = MathKristalDeduktiEncoder(registry)
        env = os.environ.copy()
        if cfg.informath_root:
            env["INFORMATH_ROOT"] = cfg.informath_root
        try:
            native = self._native_context(cfg, env, code) if cfg.native_context is not None else None
        except Exception as exc:
            raise SemantikArchitectError("SA-MATH-003", "Pinned Informath runtime unavailable", runtime_set_id=runtime.runtime_set_id, details={"error": str(exc)}) from exc
        realized: list[RealizedUnit] = []
        for unit in plan.units:
            if unit.operation_id != _MATH_OPERATION:
                raise SemantikArchitectError("SA-MATH-003", f"Informath realizer cannot realize operation {unit.operation_id}", runtime_set_id=runtime.runtime_set_id)
            formula = unit.feature_bindings.get("math_formula_ir")
            if not isinstance(formula, Mapping):
                raise SemantikArchitectError("SA-MATH-002", "Math realization unit is missing Formula IR", runtime_set_id=runtime.runtime_set_id)
            mode = str(unit.feature_bindings.get("math_mode") or "PURE").upper()
            if mode not in {"PURE", "NATURAL"}:
                raise SemantikArchitectError("SA-MATH-002", f"Unsupported math realization mode: {mode}")
            if native is None:
                source, symbols = encoder.encode(formula)
                context = ""
            else:
                context, source, symbols = encoder.encode_parts(formula, dependency_order=True)
            with tempfile.TemporaryDirectory(prefix="semantik-informath-") as tmp:
                symbol_path = Path(tmp) / "mathkristal.dkgf"
                symbol_path.write_text(symbols, encoding="utf-8")
                args = [cfg.executable, *cfg.base_args, f"-to-lang={code}", f"-add-symboltables={symbol_path}"]
                args.extend(cfg.pure_args if mode == "PURE" else cfg.natural_args)
                try:
                    if native is not None:
                        executable, base, grammar = native
                        context_path = Path(tmp) / "context.dk"
                        context_path.write_text(base.read_text(encoding="utf-8") + "\n" + context, encoding="utf-8")
                        args[0] = str(executable)
                        args.extend([f"-base={context_path}", f"-grammar={grammar}"])
                    text = self._runner(args, source, env, cfg.timeout_seconds).strip()
                except Exception as exc:
                    raise SemantikArchitectError("SA-MATH-004", "Informath realization failed", runtime_set_id=runtime.runtime_set_id, details={"unit_id":unit.unit_id,"error":str(exc)}) from exc
            if not text:
                raise SemantikArchitectError("SA-MATH-004", "Informath returned empty mathematical language", runtime_set_id=runtime.runtime_set_id, details={"unit_id":unit.unit_id})
            realized.append(RealizedUnit(unit.unit_id, text))
        return RealizationResult(tuple(realized))
