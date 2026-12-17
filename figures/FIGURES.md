# Figures

Five SVG figures documenting the skill's recovery and its two specification defects.
Each is standalone: no external fonts, no linked assets, no scripts.

| file | bytes | subject |
|---|---:|---|
| `fig1-recovery-state.svg` | 8,471 | Recovery state |
| `fig2-tla-check-defect.svg` | 10,067 | TLA+ check defect |
| `fig3-quint-reachability.svg` | 12,040 | Quint reachability |
| `fig4-x6-four-positions.svg` | 9,450 | X6, four positions |
| `fig5-version-chain.svg` | 8,669 | Version chain |

## SHA-256

```
fae0c13bbe759c09c37a235b507acbd34116425cbfa7af6f76d3c2340e4b4618  fig1-recovery-state.svg
5bea5fa334fb20e8efae4f1e22cc0d9f4812e364cfb04a6d84337f2ff866db88  fig2-tla-check-defect.svg
e0957624f5d9fc6cebf3d5f759ec929601b60a75ddebc1cf8e1d23032ec1104f  fig3-quint-reachability.svg
004fc42ebf504333129878d601ec9a8b535590b64f4c644add065f1273b96bc6  fig4-x6-four-positions.svg
43da0bf632de62b76b62209b063c5a434c67c67b14788430f0a8200cead5d14e  fig5-version-chain.svg
```

## Descriptions

**fig1-recovery-state.svg** - What survived the loss of the 1.2.6 manifest: the 1.1.0 body, the reconstruction, and the gap between them.

**fig2-tla-check-defect.svg** - The F13 defect: a check that passes without establishing what its name claims.

**fig3-quint-reachability.svg** - The F12 defect: reachable states the specification did not enumerate.

**fig4-x6-four-positions.svg** - Conflict X6 rewritten from two positions to four after the retention/capability split.

**fig5-version-chain.svg** - The 1.1.x and 1.2.x lines, the branch at 1.1.1, and where 1.2.6 would sit.

## Superseded

`fig5-version-chain.svg` shows the 1.2.6 manifest as lost and "246 / 858 = 28.7%"
of it as unrecoverable. That was the state before reconciliation.
`records/RECONCILIATION_1.2.5_to_1.2.6.txt` later closed 55 of 63 sentinels from
1.2.5, and `versions/skill.v1.2.6-candidate.yaml` was built from it. No figure
shows the 2.0.0 draft (Dec 15) or V2.0 to V2.2. fig2 and fig3 show the F13 and F12 states; V2.2 fixed further
defects in both models (see `records/V2.2_DISPOSITIONS.md`). The SVG files are left unedited as
archive artifacts.

## One recorded discrepancy

`fig1-recovery-state.svg` labels the 1.1.0 manifest "184-line yaml". The recovered
`skill.yaml` is 9,577 bytes with 183 newlines and 183 splitlines, and
`reconstruction/RECONSTRUCTION.md` states 183.

The figure is an archive artifact. It was left unedited rather than corrected,
because editing a figure to match a later count would make the archive agree with
the record by altering the archive. The discrepancy is recorded here instead.
