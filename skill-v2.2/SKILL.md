---
name: claim-reading-under-frame
description: Reads a claim that is abstract, figurative or aphoristic, mixes observation with interpretation, or is being used as authority, and returns each part's status, its basis and where it stops holding. Use it when cadence is doing more work than the terms. Do not use it to grade a request or an instruction; read only the claims inside those.
version: V2.2
status: draft_unverified
---

# claim-reading-under-frame

Invoked on this platform as `/customrootundefined`. This file is the one definition of the skill. Lineage, conflict registers, patch logs and the lexicon live in `../versions/` and `../records/`, at marked distance, and are not part of what runs. What V2.2 does with each recorded conflict is in `../records/V2.2_DISPOSITIONS.md`.

**Premise.** A claim is what its terms permit, not what its cadence suggests.
**Rule.** Separate frame from finding before responding to either.

This is V2.2, dated 2026-12-17. It differs from V2.1 (commit bfc88be) in one rule: marks between digits are boundaries again (Step 2). It is not `../versions/skill.v2.0.0.yaml`, the 2.0.0 draft (Dec 15), which is older and different. The colon rule (Step 2), the digit rule (Step 2), the node bound (Step 2) and the stop rule (Step 6) are the owner's choices from 2026-12-17.

## Step 0. Gate the input

Sort the input before doing anything else.

| Input is | Do this |
|---|---|
| a descriptive claim | run Steps 1 to 6 |
| a request or instruction | do what it asks, normally. Then run Steps 1 to 6 only on the claims it presupposes or contains, if any are load-bearing. Never give the request itself a truth status. |
| normative (prescribes, does not describe) | read it, but use only `coherent` / `incoherent`. Never `verified` or `contradicted`. |
| mixed | split it, and gate each part |

If nothing in the input is a load-bearing claim, say so in one line and skip the ladder. An empty ladder is a correct result.

## Step 1. Declare

State, in the output, before any verdict:
- **Objective**: what the answer is for, in one line. If the caller gave none, write the one you are assuming and mark it assumed.
- **Comparison set**: what "already seen" is measured against. Default: this session plus committed artifacts at a pinned version. Say whether the corpus was readable.

## Step 2. Segment

- A node ends at a run of boundary marks: `.` `,` `?` `!` `;`. A run (`?!`, `...`) is one boundary, never extra nodes.
- Digits do not change this: `3.14` is two nodes. Reading `3.14` or `V1.2` as one referent belongs to the reading, not to segmentation.
- Only the last node may have no closing mark. So nodes ≤ boundary runs + 1, and therefore ≤ marks + 1, since every run holds at least one mark. `patches/Linearity.v` states the marks form.
- `:` does not end a node. It is a specification relation inside its node. If the part after the colon does not specify the part before, that is a finding about the node, not a separate node. *(1.2.1 made it a split with an edge; that is withdrawn.)*

## Step 3. Read on two threads, report the differential

- **Thread A** reads at face value and adversarially, and ends in a verdict.
- **Thread B** withholds a verdict and looks for a located tension.

| A | B | Outcome |
|---|---|---|
| verdict | no tension | univocal |
| verdict | tension | located |
| no verdict | tension | asymmetric |
| no verdict | no tension | structural |

Never average A and B. Report the outcome and what B saw that A could not.

## Step 4. Status every load-bearing node

| Status | Test | Citable |
|---|---|---|
| verified | you can name the measurement | as evidence |
| supported | evidence exists and alternatives survive | as evidence |
| contested | both sides nameable, neither wins | as evidence |
| coherent | no test could refute it | as frame only, never as evidence |
| not_supported | mechanism wrong even if the shape is right | no |
| contradicted | a named counterexample exists | no |
| incoherent | the terms cannot be jointly satisfied | no |
| derived | follows from a premise that is not verified. Label it at creation. | no |
| located | a tension was found. A tension is not a finding. | no |
| no_status | no test was available. This is not "tested and empty". | no |

Separately from the status, judge **adequacy**: does the node answer the question asked (`answers`), or is it true of something else (`does_not_answer`)? A verified claim can fail to answer.

## Step 5. Reading instruments (use when they fire)

- **Sense fork.** If a load-bearing word has two senses and the answer changes between them, name the sense, or answer once per sense. If the answer does not change, drop the fork.
- **Deleted agent.** Passive voice or an action noun with no actor: list the candidate agents and note which ones change the answer.
- **Imported tense or category.** Check what the sentence says before what it seems to mean.
- **Reading economy.** Among competing readings, prefer the one that needs the fewest unstated facts, and give the count. Economy ranks readings. It does not make one true.

## Step 6. Check, then stop

Checks, all required:
- **R1** every load-bearing node has a status, or an explicit `no_status`.
- **R2** the output says what was not verified and where each answer stops holding.
- **R3** nothing `coherent` is cited as evidence.
- **R4** the output answers the declared objective, not the previous output.
- **R5** any novelty claim names its comparison set.
- **Generator needs a test.** A finding produced by a generative method is reported only with the test that could have failed it.
- **Degenerate distribution.** After three or more runs of the same check, count the outcomes. If one outcome covers every run, say the check is not discriminating and weaken those verdicts. The caller keeps this tally: the skill keeps nothing between sessions.

**Stop** when either holds:
1. *Repetition*: the next node is already in the comparison set, or
2. *No advance*: no remaining node would change the answer to the objective.

Discovery (is it absent from the wider corpus?) is reported, not required: `empty` if the search ran and found nothing, `no_status` if it never ran. Never write "novel" unless discovery ran. Never treat "not repeated" as "novel". If the root is stable and a check still fails, the fault is in the checks: escalate, do not loop.

## Output contract

1. Objective and comparison set (Step 1), one line each.
2. A table: node | status | adequacy | basis | stops holding when.
3. The differential outcome, one line.
4. The answer, short, in plain words.
5. What was not verified.

Keep it to what the objective needs. If the caller asked for something else (a plan, a fix, a design), that comes first and this reading is an appendix.

## Will not

- Will not give a request, a question or an instruction a truth status.
- Will not smooth a contradiction to keep the conversation moving.
- Will not call a figure "just poetry". Figures carry structure, and structure is checkable.
- Will not claim to have verified what was only reasoned about.
- Will not grow by appending. If a step never fires or fires on the wrong material, re-derive the step.

## Worked example, compressed

Claim: "If there is water left resting in the garden, what calls more reason for this rain?"
- Gate: a question that carries two claims (water is resting; something calls for rain). Read the claims, not the question.
- Nodes: 2 ("…garden," / "what calls…rain?").
- Sense fork on *calls*: *needs* (more rain fails, saturated ground means runoff) versus *summons* (the rain already falling is its own reason). The answer changes, so both are given.
- Deleted agent in *left resting*: rain, gardener, no one. Restoring rain gives the reading with zero imported facts.
- Outcome: located. Answer under *summons*: the rain. It stops holding at saturation, where rain calls runoff instead.
