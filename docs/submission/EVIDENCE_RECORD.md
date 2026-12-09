# Evidence record (one page)

| Step | Link |
| --- | --- |
| Acceptance criterion | AC-01: ≥ 9/10 labelled requests return the expected process ID with all required fields |
| Issue | #1 – confident wrong match (D-1 VPN, D-2 laptop + home office → P08) |
| Design decision | [docs/adr/ADR-01-keyword-weighting.md](../adr/ADR-01-keyword-weighting.md) (option 1 chosen, option 2 rejected) |
| Version before (v1) | commit `697324a` (tag `Beforebug` = `73a663a`, same `prototype/index.html`) · tag `v1-before-fix`: **missing, to be created on 697324a** |
| Change | commit `37b137b` (direct to `main`) · diff `697324a..37b137b` · **no PR, no review (missing link)** |
| Version after (v2) | commit `37b137b` · tag `v2-after-fix`: **missing, set after review** |
| Tool output before | [CI run 48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734) on 697324a: 15 tests, 11 passed, 4 failed (TC-10 – TC-13) · `Evidence/v1/` |
| Tool output after | [CI run 48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333), [CI run 48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375) on 37b137b: 15/15 passed · `Evidence/v2/run1` (local 15/15, screenshots TC-01 – TC-15) |
| Alternative checked | 67baeda (Annika): 15/15, [CI run 48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) · `Evidence/v2/alt-annika-67baeda` — rejected, see ADR-01 |
| Reproduced by | **missing** – second team member, own machine (`Evidence/v2/run2`) |
| Limitation | only Chromium tested; TC-08/TC-15 inject data in memory; only three context keywords down-weighted |

## Open items before the release decision
- [ ] Create tag `v1-before-fix` on `697324a`
- [ ] Review of `697324a..37b137b` by a second person
- [ ] Create tag `v2-after-fix` on the reviewed commit
- [x] v2 report and screenshots in `Evidence/v2/run1`
- [ ] Independent reproduction on a second machine
