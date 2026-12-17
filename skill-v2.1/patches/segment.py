"""Proposed replacement for segment() in artifacts/reference.py.

artifacts/reference.py lives in bugfixbob/undefined_skill_call, not in this
repository. This file is not yet wired into it.

One definition of a node, matching the rule in SKILL.md 3.0.0-draft:

- Boundary marks are . , ? ! ;
- A run of consecutive boundary marks ("?!", "...") is ONE boundary.
- A mark between two digits ("3.14", "1,000") is not a boundary.
- ":" is never a boundary. It is recorded as a relation inside its node.
- A node is the text up to and including its closing mark run. Text after the
  last boundary is a final node with no mark. Whitespace-only pieces are dropped.

Consequence (the bound A5 should prove): nodes <= boundary_runs + 1, and only
the last node may carry zero marks.
"""

from __future__ import annotations

from dataclasses import dataclass

BOUNDARY = ".,?!;"
RELATION = ":"


@dataclass(frozen=True)
class Node:
    text: str
    marks: str          # the closing run, "" only for a final unmarked node
    relations: tuple[int, ...]   # offsets of ":" inside text


def _is_numeric_mark(text: str, i: int) -> bool:
    return (
        text[i] in ".,"
        and 0 < i < len(text) - 1
        and text[i - 1].isdigit()
        and text[i + 1].isdigit()
    )


def segment_nodes(text: str) -> list[Node]:
    out: list[Node] = []
    buf: list[str] = []
    prefix = ""          # a mark run that came before any text
    i, n = 0, len(text)
    while i < n:
        ch = text[i]
        if ch in BOUNDARY and not _is_numeric_mark(text, i):
            j = i
            while j < n and text[j] in BOUNDARY:
                j += 1
            run = text[i:j]
            body = "".join(buf)
            buf = []
            i = j
            if body.strip():
                full = (prefix + body + run).strip()
                prefix = ""
                out.append(Node(full, run, _relations(full)))
            elif out:
                # A mark run with no text before it closes the previous node.
                prev = out[-1]
                full = prev.text + body + run
                out[-1] = Node(full, prev.marks + run, _relations(full))
            else:
                # Leading marks: kept as text of the first node, not a boundary.
                prefix += body + run
            continue
        buf.append(ch)
        i += 1
    tail = (prefix + "".join(buf)).strip()
    if tail.strip(BOUNDARY + " "):
        out.append(Node(tail, "", _relations(tail)))
    return out


def _relations(s: str) -> tuple[int, ...]:
    return tuple(k for k, c in enumerate(s) if c == RELATION)


def segment(text: str) -> list[str]:
    """Signature-compatible with the 1.1.0 reference: node texts only."""
    return [node.text for node in segment_nodes(text)]


def boundary_runs(text: str) -> int:
    return sum(1 for node in segment_nodes(text) if node.marks)
