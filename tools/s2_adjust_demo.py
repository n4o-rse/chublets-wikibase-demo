"""One-off: adjusts tests/test_demo.py and README.md of the demo to the six items made on 2026-12-06
(five file formats Q936-Q940 and the chublet alligator-ca Q941). Each replacement is checked first; nothing is written if one does not match.
Can be deleted afterwards. Run from the repository root: python tools/s2_adjust_demo.py"""
import pathlib, sys

EDITS = {
    "tests/test_demo.py": [
        ("test_there_are_420_chublets_once_the_merges_are_counted", "test_there_are_421_chublets_once_the_merges_are_counted"),
        ("self.assertEqual(len(chublets), 420)", "self.assertEqual(len(chublets), 421)"),
        ('        self.assertEqual(sum(1 for i in chublets if self.entities[i]["origin"] == "wikidata"), 6)\n',
         '        self.assertEqual(sum(1 for i in chublets if self.entities[i]["origin"] == "wikidata"), 6)\n'
         '        self.assertEqual(sum(1 for i in chublets if self.entities[i]["origin"] == ""), 1)    # alligator-ca, made by hand on 2026-12-06 (data/edits/2026-12-06-pipe-formats.qs)\n'),
        ("3 + 10 + 149 + len(NEW_PROPERTIES) + 7 + imported - merged)",
         "3 + 10 + 149 + len(NEW_PROPERTIES) + 7 + 6 + imported - merged)   # 6 = five file formats and alligator-ca (data/edits/2026-12-06-*.qs)"),
    ],
    "README.md": [("421 in all", None), ("420 in all", "421 in all")],
}

root = pathlib.Path(".")
out = {}
for name, pairs in EDITS.items():
    text = (root / name).read_text(encoding="utf-8")
    for old, new in pairs:
        if new is None:
            continue
        if text.count(old) != 1:
            if name == "README.md" and "421 in all" in text:
                continue
            sys.exit(f"ERROR: {name}: expected exactly one match for {old[:60]!r}, found {text.count(old)}; nothing written")
        text = text.replace(old, new)
    out[name] = text
for name, text in out.items():
    (root / name).write_text(text, encoding="utf-8", newline="")
    print("written", name)
