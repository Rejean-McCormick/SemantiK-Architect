"""Exercise one feature change at a time on locked private Defluens candidates."""
from __future__ import annotations

import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from copy import deepcopy
from hashlib import sha256
import json
import os
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from semantik_architect.conformance.candidate import CandidateConformance
from semantik_architect.conformance.defluens_practical import PRACTICAL_LANGUAGES, PROBES
from semantik_architect.domain.errors import SemantikArchitectError
from prepare_defluens_practical_candidate import STANDALONE_LOCALES


# The reference for the negative attribute is a PRESENT tired state, not
# the past state from the official suite. Both sides must use the same time.
VARIANTS = (
    ("quantity-negative", "quantity", "polarity", "negative"),
    ("quantity-past", "quantity", "q_tense", "past"),
    ("quantity-future", "quantity", "q_tense", "future"),
    ("past-event-negative", "past-event", "polarity", "negative"),
    ("attribute-negative", "past-state", "polarity", "negative"),
    ("location-negative", "location", "polarity", "negative"),
    ("conditional-instruction-negative", "conditional-instruction", "polarity", "negative"),
    ("possibility-negative", "possibility", "polarity", "negative"),
    ("quantity-one", "quantity", "q_quantity", 1),
    ("quantity-three", "quantity", "q_quantity", 3),
)


def change(request, slot, value):
    result = deepcopy(request)
    graph = result["semantic_graph"]
    if slot == "polarity":
        graph["statements"][0]["polarity"] = value
    else:
        node = next(n for n in graph["nodes"] if n["id"] == slot)
        node["value"] = value
    result.pop("request_id")
    canonical = json.dumps(result, ensure_ascii=False, sort_keys=True, separators=(",", ":"))
    result["request_id"] = "sha256:" + sha256(canonical.encode("utf8")).hexdigest()
    return result


def inspect(bundle: Path):
    suite = json.loads((bundle / "conformance.suite.json").read_text(encoding="utf8"))
    language = suite["language"]
    runner = CandidateConformance(bundle, suite["runtime_set_id"])
    bridge = json.loads((bundle / "bridge.json").read_text(encoding="utf8"))
    extra = set(bridge.get("candidate_variants", ()))
    if extra and (language not in STANDALONE_LOCALES or not runner.lock["concrete"].endswith("Extended")
                  or not extra <= {entry[0] for entry in VARIANTS}):
        raise ValueError(f"Inconsistent private extension for {language}")
    cases = {case["case_id"]: case for case in suite["cases"]}
    if set(cases) != set(PROBES) or len(suite["cases"]) != len(PROBES):
        raise ValueError(f"Incomplete practical suite for {language}")
    outputs = []
    for name, intent, slot, value in VARIANTS:
        case = cases[intent]
        request = case["request"]
        reference = case["expected"]["plain_text"]
        if name == "attribute-negative":
            request = change(request, "q_tense", "present")
            reference = runner.render(request)["plain_text"]
        request = change(request, slot, value)
        restricted = language in STANDALONE_LOCALES and name != "conditional-instruction-negative" and name not in extra
        result = {"language": language, "variant": name, "intent": intent, "reference": reference,
                  "request_id": request["request_id"], "restricted": restricted}
        try:
            text = runner.render(request)["plain_text"]
            result["text"] = text
            if restricted:
                result["status"] = "unexpected_support"
            elif not text.strip():
                result["status"] = "empty"
            elif text == reference:
                result["status"] = "same_as_reference"
            else:
                result["status"] = "distinct"
        except SemantikArchitectError as exc:
            result["error"] = exc.envelope.code
            result["status"] = "restricted" if restricted and exc.envelope.code == "SA-GF-001" else "failed"
        outputs.append(result)
    return outputs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--candidates", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--gf-exe", type=Path, help="Use the GF command-line backend for this diagnostic")
    parser.add_argument("--languages", choices=tuple(PRACTICAL_LANGUAGES), nargs="+")
    args = parser.parse_args()
    if args.gf_exe:
        if not args.gf_exe.is_file():
            parser.error("GF executable not found")
        os.environ["SEMANTIK_GF_EXECUTABLE"] = str(args.gf_exe.resolve())
    languages = args.languages or list(PRACTICAL_LANGUAGES)
    if len(languages) != len(set(languages)) or args.output.exists():
        parser.error("Select distinct locales and a new output path")
    paths = [args.candidates / f"defluens-practical-{loc}-1" for loc in languages]
    with ThreadPoolExecutor(max_workers=4) as workers:
        rows = [row for group in workers.map(inspect, paths) for row in group]
    totals = Counter(row["status"] for row in rows)
    report = {"schema_id": "defluens.practical-variants/1.0", "candidate_only": True,
              "languages": languages, "totals": dict(totals), "cases": rows}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("x", encoding="utf8") as stream:
        json.dump(report, stream, indent=2, ensure_ascii=False)
    print(dict(totals))
    return int(bool(set(totals) - {"distinct", "restricted"}))


if __name__ == "__main__":
    raise SystemExit(main())

