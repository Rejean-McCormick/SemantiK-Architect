from __future__ import annotations
import argparse, json, sys
from pathlib import Path
from ..python_sdk import SemantikArchitect
from ....conformance.defluens_practical import PRACTICAL_LANGUAGES, PROBES, make_request, practical_catalog
from ....domain.errors import SemantikArchitectError


def _load(path:str)->dict:
    if path=='-': return json.load(sys.stdin)
    return json.loads(Path(path).read_text(encoding='utf-8'))

def main(argv:list[str]|None=None)->int:
    p=argparse.ArgumentParser(prog='semantik-architect')
    p.add_argument('--runtime-root',default='runtime')
    sub=p.add_subparsers(dest='command',required=True)
    for name in ('render','validate-request','explain'):
        sp=sub.add_parser(name); sp.add_argument('request',help='request JSON path or - for stdin')
    mp=sub.add_parser('project-math'); mp.add_argument('formula',help='MathKristal projection or Formula IR JSON path'); mp.add_argument('--language',required=True); mp.add_argument('--locale'); mp.add_argument('--mode',choices=['PURE','NATURAL'],default='PURE'); mp.add_argument('--profile')
    mr=sub.add_parser('render-math'); mr.add_argument('formula',help='MathKristal projection or Formula IR JSON path'); mr.add_argument('--language',required=True); mr.add_argument('--locale'); mr.add_argument('--mode',choices=['PURE','NATURAL'],default='PURE'); mr.add_argument('--profile')
    pv=sub.add_parser('preview-candidate', help='Development-only real GF candidate preview; never releases')
    pv.add_argument('request', help='CommunicationRequest JSON path or - for stdin')
    pv.add_argument('--candidate-dir', required=True)
    pv.add_argument('--runtime-set-id', required=True)
    pb=sub.add_parser('preview-candidate-batch', help='One locked real GF candidate per batch, development only')
    pb.add_argument('batch', help='JSON vectors of canonical requests; - for stdin')
    pb.add_argument('--candidate-dir', required=True)
    pb.add_argument('--runtime-set-id', required=True)
    ar=sub.add_parser('defluens-attribute-request', help='Build a canonical typed request from explicit attribute selections (development only)')
    ar.add_argument('--subject',required=True)
    ar.add_argument('--attribute',required=True)
    ar.add_argument('--polarity',required=True)
    ar.add_argument('--tense',required=True)
    sub.add_parser('capabilities')
    sub.add_parser('defluens-core-catalog', help='Bounded development semantic operations; candidate only')
    cr=sub.add_parser('defluens-core-request', help='Map typed JSON recipe to canonical SemantiK request (candidate only)')
    cr.add_argument('recipe', help='Recipe JSON path or - for stdin')
    cb=sub.add_parser('defluens-core-batch', help='Validate bounded core recipes through SemantiK in one process; candidate only')
    cb.add_argument('batch', help='JSON batch path or - for stdin')
    sub.add_parser('defluens-practical-catalog', help='List the 20 official practical languages and their RuntimeSet profiles')
    practical=sub.add_parser('defluens-practical-request', help='Build a sourced practical WordBench probe')
    practical.add_argument('--language', choices=tuple(PRACTICAL_LANGUAGES), required=True)
    practical.add_argument('--locale', help='Target locale, defaults to the language code')
    practical.add_argument('--intent', choices=tuple(PROBES), required=True)
    practical.add_argument('--source-ref', action='append', required=True)
    sub.add_parser('defluens-intents', help='Development map for the 15 practical intents; no release claim')
    dik=sub.add_parser('inspect-dik-lexicon', help='Inspect read-only diK/WordBench lexical candidate; no release')
    dik.add_argument('--bundle', required=True)
    vr=sub.add_parser('validate-runtime'); vr.add_argument('runtime_set_id')
    cf=sub.add_parser('conformance'); cf.add_argument('suite', nargs='?'); cf.add_argument('--suite', dest='suite_option'); cf.add_argument('--runtime-set-id'); cf.add_argument('--output'); cf.add_argument('--candidate-dir')
    sv=sub.add_parser('serve'); sv.add_argument('--host',default='127.0.0.1'); sv.add_argument('--port',type=int,default=8765)
    args=p.parse_args(argv); app=SemantikArchitect.from_runtime_root(args.runtime_root)
    try:
        if args.command=='preview-candidate':
            if not (Path(args.candidate_dir)/'pipeline.lock.json').is_file():
                raise SemantikArchitectError('SA-RUN-001', 'GF candidate is absent: first compile a PGF through WordBench', runtime_set_id=args.runtime_set_id)
            from ....conformance.candidate import CandidateConformance
            candidate = CandidateConformance(args.candidate_dir, args.runtime_set_id)
            result = candidate.render(_load(args.request))
            out = {
                'schema_version':'1.0', 'status':'CANDIDATE_PREVIEW',
                'qualification':'DEVELOPMENT_ONLY_REAL_GF',
                'released':False, 'activated':False, 'linguistically_certified':False,
                'runtime_set_id':args.runtime_set_id,
                'communication_result':result,
            }
        elif args.command=='preview-candidate-batch':
            from .defluens_core import preview_core_batch
            out=preview_core_batch(_load(args.batch), args.candidate_dir, args.runtime_set_id)
        elif args.command=='defluens-attribute-request':
            from .defluens_attribute import compose_request
            out=compose_request(args.subject,args.attribute,args.polarity,args.tense)
        elif args.command=='defluens-core-catalog':
            from .defluens_core import catalog
            out=catalog()
        elif args.command=='defluens-core-request':
            from .defluens_core import compose_core_request
            out=compose_core_request(_load(args.recipe))
        elif args.command=='defluens-core-batch':
            from .defluens_core import validate_core_batch
            out=validate_core_batch(_load(args.batch))
        elif args.command=='defluens-practical-catalog':
            out=practical_catalog()
        elif args.command=='defluens-practical-request':
            out=make_request(language=args.language, locale=args.locale or args.language,
                             intent=args.intent, source_refs=args.source_ref)
        elif args.command=='render': out=app.render(_load(args.request))
        elif args.command=='validate-request': out=app.validate_request(_load(args.request))
        elif args.command=='explain': out=app.explain(_load(args.request))
        elif args.command=='project-math':
            raw=_load(args.formula); payload=raw if raw.get('contract')== 'semantik.mathkristal-formula-ir.communication-projection/1.0' else {'contract':'semantik.mathkristal-formula-ir.communication-projection/1.0','formula_ir':raw}
            out=app.project_mathkristal(payload,target_language=args.language,target_locale=args.locale,mode=args.mode,capability_profile=args.profile)
        elif args.command=='render-math':
            raw=_load(args.formula); payload=raw if raw.get('contract')== 'semantik.mathkristal-formula-ir.communication-projection/1.0' else {'contract':'semantik.mathkristal-formula-ir.communication-projection/1.0','formula_ir':raw}
            out=app.render_mathkristal(payload,target_language=args.language,target_locale=args.locale,mode=args.mode,capability_profile=args.profile)
        elif args.command=='capabilities': out=app.capabilities()
        elif args.command=='inspect-dik-lexicon':
            from ....conformance.dik_lexicon import inspect
            out=inspect(Path(args.bundle))
        elif args.command=='defluens-intents':
            from ....conformance.defluens_intents import describe_practical_intents
            out=describe_practical_intents()
        elif args.command=='validate-runtime': out=app.validate_runtime(args.runtime_set_id)
        elif args.command=='conformance':
            from ....conformance.harness import ConformanceHarness
            suite_path=args.suite_option or args.suite
            if not suite_path or (args.suite and args.suite_option): raise ValueError('Provide exactly one suite path')
            suite=_load(suite_path)
            if args.runtime_set_id and suite['runtime_set_id'] != args.runtime_set_id: raise ValueError('Suite runtime identity mismatch')
            if args.candidate_dir:
                from ....conformance.candidate import CandidateConformance
                candidate=CandidateConformance(args.candidate_dir,args.runtime_set_id or suite['runtime_set_id'])
                if Path(suite_path).resolve() != candidate.root/'conformance.suite.json': raise ValueError('Suite must be the locked candidate suite')
                app=candidate
            out=ConformanceHarness(app).run(suite).to_dict()
            if args.output:
                target=Path(args.output); target.parent.mkdir(parents=True,exist_ok=True)
                target.write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
        else:
            from ..http import serve
            serve(args.runtime_root,args.host,args.port); return 0
        print(json.dumps(out,ensure_ascii=False,indent=2)); return 1 if (args.command=='conformance' and not out.get('passed')) or (args.command=='validate-runtime' and not out.get('valid')) else 0
    except SemantikArchitectError as exc:
        print(json.dumps(exc.to_dict(),ensure_ascii=False,indent=2),file=sys.stderr); return 2
    except (KeyError,TypeError,ValueError,FileNotFoundError,RuntimeError,json.JSONDecodeError) as exc:
        err={"schema_version":"1.0","code":"SA-REQ-001","category":"REQUEST_INVALID","stage":"validation","message_safe":str(exc),"retryable":False}
        print(json.dumps(err,ensure_ascii=False,indent=2),file=sys.stderr); return 2

if __name__=='__main__': raise SystemExit(main())
