# Evidence v2 (after the fix for issue #1)

**v2 = commit `37b137b`** (see ADR-01).

| Item | Status |
| --- | --- |
| `run1/` | Robot suite on `37b137b`, 09.12.2026, Linux container (Claude Code session, Chromium via Playwright): **15 tests, 15 passed, 0 failed** |
| `run2/` | **missing** – second team member on their own machine: `robot --outputdir Evidence/v2/run2 tests/` (ATOS-06) |
| GitHub Actions | [run 48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333) · [run 48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375) on 37b137b: success |
| Before/after TC-10 – TC-13 | before: `../v1/run1/screens/TC-1*.png` · after: `run1/screens/TC-1*.png` |
| `demo-1ba552c/` | Robot suite on the **demo version** `1ba552c` (09.12.2026, same container setup): **15/15 passed** · CI [run 48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) |
| `alt-annika-67baeda/` | rejected alternative (option 2 in ADR-01), same suite on `67baeda`: 15/15 passed · CI [48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) |

Tag `v2-after-fix` is set on `1ba552c` only after the diff `697324a..1ba552c` has been reviewed (#20).
