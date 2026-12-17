"""Plain checks for patches/segment.py. No third-party packages.

This also covers 1.2.x defect D4 for this segmenter: the cases assert exact
output, so an overcount fails.

Run: python3 -I check_segment.py   (from this folder)
"""
import random
import string
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from segment import BOUNDARY, segment, segment_nodes, boundary_runs  # noqa: E402

CASES = {
    "Wait?!": ["Wait?!"],
    "Hello...": ["Hello..."],
    "3.14 is pi.": ["3.", "14 is pi."],
    "It costs 1,000 dollars, roughly.": ["It costs 1,", "000 dollars,", "roughly."],
    "a: b": ["a: b"],
    "x; y: z, w.": ["x;", "y: z,", "w."],
    "no marks": ["no marks"],
    "": [],
    "...": [],
    "a. . b": ["a. .", "b"],
}

failures = 0
for text, want in CASES.items():
    got = segment(text)
    ok = got == want
    failures += not ok
    print(("ok  " if ok else "FAIL"), repr(text), "->", got, "" if ok else f"(want {want})")

# Properties over random text, 20,000 samples.
alphabet = string.ascii_letters[:6] + "  0123" + BOUNDARY + ":"
rng = random.Random(7)
for _ in range(20000):
    t = "".join(rng.choice(alphabet) for _ in range(rng.randint(0, 30)))
    nodes = segment_nodes(t)
    runs = boundary_runs(t)
    # P1: node bound the Coq artifact should prove
    assert len(nodes) <= runs + 1, (t, nodes)
    # P2: only the last node may be unmarked
    assert all(nd.marks for nd in nodes[:-1]), (t, nodes)
    # P3: no node is a bare mark run
    assert all(nd.text.strip(BOUNDARY + " ") for nd in nodes), (t, nodes)
    # P4: the colon never creates a node
    assert len(segment_nodes(t.replace(":", "x"))) == len(nodes), (t,)
    # P5: no text is lost (ignoring whitespace)
    if t.strip(BOUNDARY + " "):
        assert "".join(t.split()) == "".join("".join(nd.text.split()) for nd in nodes), (t, nodes)
print("properties: 20000 random inputs, P1-P5 hold")
sys.exit(1 if failures else 0)
