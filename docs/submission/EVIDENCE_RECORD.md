# Evidence record (one page)

Status: final, 15.12.2026

| Step | Link |
| --- | --- |
| Acceptance criterion | AC-01: ≥ 9/10 labelled requests return the expected process ID with all required fields |
| Issue | #1 – confident wrong match (D-1 VPN → P03, D-2 laptop + home office → P08) |
| Design decision | [docs/adr/ADR-01-keyword-weighting.md](../adr/ADR-01-keyword-weighting.md) (option 1 chosen, option 2 rejected) |
| Version before (v1) | tag `v1-before-fix` = commit `697324a` (older tag `Beforebug` = `73a663a`, same `prototype/index.html`) |
| Change | commit `37b137b`, pushed directly to `main` **without a PR**; diff `697324a..37b137b` was reviewed **afterwards** in #20 |
| Version after (v2) | tag `v2-after-fix` = commit `1ba552c` (fix 37b137b + regression view a291c7b + refactor) = demo version |
| Tool output before | [CI run 48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734) on 697324a: 15 tests, 11 passed, 4 failed (TC-10 – TC-13) · `Evidence/v1/` |
| Tool output after | [CI run 48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333), [CI run 48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375) on 37b137b: 15/15 · `Evidence/v2/run1` |
| Demo version tested | `1ba552c`: local 15/15 (`Evidence/v2/demo-1ba552c`) · [CI run 48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065): 15/15 |
| Reproduced by | second team member on his own Windows machine: 15/15 (`Evidence/v2/run2`) |
| Alternative checked | 67baeda (Annika): 15/15, [CI run 48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) · `Evidence/v2/alt-annika-67baeda` – rejected, see ADR-01 |
| AC-02 | simulated 5/5 (fictional personas, estimated times, approved by lecturer) – not a real user test · `docs/verification/usability-AC-02.md` |
| Limitation | only Chromium tested; TC-08/TC-15 inject data in memory; only three context keywords down-weighted; plurals and synonyms (PC, Rechner) not matched |
| Note on `main` | `main` contains later commits (#26 logo path, #27 refactor). The demo and all evidence refer to tag `v2-after-fix`, not to `main`. |

## Checklist
- [x] Tag `v1-before-fix` on `697324a`
- [x] Review of `697324a..1ba552c` by a second person (#20) – after the merge, not before
- [x] Tag `v2-after-fix` on `1ba552c`
- [x] v2 report and screenshots in `Evidence/v2/run1`
- [x] Independent reproduction on a second machine (`Evidence/v2/run2`)
- [ ] AC-02 usability session with 5 first-time users
