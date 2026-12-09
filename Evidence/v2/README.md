# Evidence v2 (after the fix for issue #1)

**v2 = commit `37b137b`** (see ADR-01).

| Item | Status |
| --- | --- |
| `run1/` | Robot suite on `37b137b`, 09.12.2026, Linux container (Claude Code session, Chromium via Playwright): **15 tests, 15 passed, 0 failed** |
| `run2/` | Independent local run by Mehmet on **`1ba552c`** (prototype hash below), Windows, 09.12.2026: Python 3.13.7, Robot Framework 7.5.1, Playwright 1.63.0, Chromium 153.0.8010.12; **15 tests, 15 passed, 0 failed**. Prototype SHA-256: `8650CB78B35052A86CA2B7A958785C8761541FD667F0E7E3A2BA152818A80D8D`. Artifacts: `report.html`, `log.html`, `output.xml`, `screens/` (15 screenshots). |
| `demo-1ba552c/` | Robot suite on the **demo candidate** `1ba552c` (09.12.2026, Linux container): **15/15 passed** · CI [run 48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) |
| GitHub Actions | [run 48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333) · [run 48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375) on 37b137b: success |
| Before/after TC-10 – TC-13 | before: `../v1/run1/screens/TC-1*.png` · after: `run1/screens/TC-1*.png` |
| `alt-annika-67baeda/` | rejected alternative (option 2 in ADR-01), same suite on `67baeda`: 15/15 passed · CI [48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) |

Tag `v2-after-fix` is set on the final demo commit only after the diff from `697324a` has been reviewed against AC-01 (#20).

Run 2 was started from a ZIP download of `main` with `robot --outputdir <folder> tests/` and copied here. Keep this run intact; use a new numbered folder for later runs.
