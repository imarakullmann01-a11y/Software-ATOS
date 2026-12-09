# Evidence record (one page)

| Step | Link |
| --- | --- |
| Acceptance criterion | AC-01: ≥ 9/10 labelled requests return the expected process ID with all required fields |
| Issue | #1 – confident wrong match (D-1 VPN → P03, D-2 laptop + home office → P08) |
| Design decision | [docs/adr/ADR-01-keyword-weighting.md](../adr/ADR-01-keyword-weighting.md) |
| Version before (v1) | commit `697324a` (tag `Beforebug` = `73a663a`, same `prototype/index.html`) · tag `v1-before-fix`: **missing, to be created on 697324a** |
| Change | commits `2df9d64`, `67baeda` (direct to `main`) · diff `697324a..67baeda` · **no PR, no review (missing link)** |
| Version after (v2) | commit `67baeda` · tag `v2-after-fix`: **missing, set after review** |
| Tool output before | [CI run 48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734) on 697324a: 15 tests, 11 passed, 4 failed (TC-10 – TC-13) · `Evidence/v1/` |
| Tool output after | [CI run 48279239283](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279239283) on 2df9d64 and [CI run 48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) on 67baeda: 15/15 passed · `Evidence/v2/run1` (local run 15/15, screenshots TC-01 – TC-15) |
| Reproduced by | **missing** – second team member, own machine |
| Limitation | only Chromium tested; TC-08/TC-15 inject data in memory; keyword classification `strong`/`ctx` is manual |

## Open items before the release decision
- [ ] Create tag `v1-before-fix` on `697324a`
- [ ] Review of `697324a..67baeda` by a second person (comment on issue #1 or a review PR)
- [ ] Create tag `v2-after-fix` on the reviewed commit
- [x] Add v2 screenshots / report to `Evidence/v2/run1`
- [ ] Independent reproduction on a second machine
