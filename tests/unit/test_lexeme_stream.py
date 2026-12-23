"""Local parser and provenance checks. No external dumps or GF installation."""
import bz2
import gzip
import io
import json
import tempfile
import unittest
from pathlib import Path

from semantik_architect.adapters.lexical.local_wikidata.lexeme_dump import (
    _iter_objects,
    iter_json_records,
    lexical_artifact_entries_from_wikidata_record,
)


class LexemeStreamTests(unittest.TestCase):
    def test_lexeme_count_is_independent_of_layout_and_compression(self):
        records = [{"id": "L1", "note": "exemple }, ]"}, {"id": "L2"}, {"id": "L1"}]
        compact = [json.dumps(r) for r in records]
        mixed = [compact[0], json.dumps(records[1], indent=2), compact[2]]
        layouts = [
            json.dumps(records),
            json.dumps(records, indent=2),
            "[\n" + ",\n".join(mixed) + "\n]",
            "\r\n".join(compact),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for layout in layouts:
                for ext, pack in [("", bytes), (".gz", gzip.compress), (".bz2", bz2.compress)]:
                    with self.subTest(layout=layout, ext=ext):
                        source = Path(tmp) / ("test.json" + ext)
                        source.write_bytes(pack(layout.encode("utf-8-sig")))
                        self.assertEqual(list(iter_json_records(source)), records)

    def test_large_record_does_not_rewind_or_require_unbounded_read(self):
        class Sequential(io.StringIO):
            def seek(self, *args):
                raise AssertionError("Unexpected rewind")

            def read(self, size=-1):
                if size < 0:
                    raise AssertionError("Unexpected unbounded read")
                return super().read(size)

        records = [{"id": "L1"}, {"id": "L2", "note": 'à"\\[]' * 50000}, {"id": "L3"}]
        stream = Sequential(json.dumps(records, ensure_ascii=False))
        records_read = _iter_objects(stream)
        self.assertEqual(next(records_read), records[0])
        self.assertLess(stream.tell(), len(stream.getvalue()))
        self.assertEqual(list(records_read), records[1:])

    def test_malformed_array_does_not_restart(self):
        stream = _iter_objects(io.StringIO('[\n{"id":"L1"},\n{"id":'))
        self.assertEqual(next(stream), {"id": "L1"})
        with self.assertRaises(ValueError):
            next(stream)
        for invalid in ('[{},]', '[{}{}]', '[{}', '[', '[] {}'):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                list(_iter_objects(io.StringIO(invalid)))
        self.assertEqual(list(_iter_objects(io.StringIO("[]"))), [])

    def test_per_field_language_and_distinct_senses(self):
        record = {
            "id": "L1",
            "lemmas": {"fr": {"value": "mot"}},
            "lexicalCategory": "Q24905",
            "forms": [
                {"id": "L1-F1", "representations": {"fr": {"value": "mots"}}},
                {"id": "L1-F2", "representations": {"fr-CA": {"value": "mot"}}},
            ],
            "senses": [
                {"id": "L1-S1", "wikidataItem": {"id": "Q1"},
                 "glosses": {"fr-CA": {"value": "sens local"}, "fr": {"value": "sens"}}},
                {"id": "L1-S2", "wikidataItem": {"id": "Q1"}},
            ],
        }
        result = lexical_artifact_entries_from_wikidata_record(record, "fr-CA")
        self.assertEqual([r["sense_ref"] for r in result], ["wikidata:L1-S1", "wikidata:L1-S2"])
        self.assertEqual(result[0]["language"], "fr-CA")
        props = result[0]["properties"]
        self.assertEqual(props["lemma_language"], "fr")
        self.assertEqual(props["gloss"], "sens local")
        self.assertEqual(props["gloss_language"], "fr-CA")
        self.assertIsNone(result[1]["properties"]["gloss_language"])
        self.assertEqual([f["effective_language"] for f in props["forms"]], ["fr", "fr-CA"])
        self.assertEqual(lexical_artifact_entries_from_wikidata_record(record, "de"), [])
