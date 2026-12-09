# Evidence v2 (after the fix for issue #1)

| Item | Status |
| --- | --- |
| `run1/` | Robot suite on commit `67baeda` (`prototype/index.html` v2), 09.12.2026, Linux container (Claude Code session, Chromium via Playwright): **15 tests, 15 passed, 0 failed** |
| `run2/` | **missing** – must be run by a second team member on their own machine: `robot --outputdir Evidence/v2/run2 tests/` |
| GitHub Actions | [run 48279239283](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279239283) (2df9d64) · [run 48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904) (67baeda): success |
| Before/after TC-10 – TC-13 | before: `../v1/run1/screens/TC-1*.png` · after: `run1/screens/TC-1*.png` |

Example TC-10 ("I need access to the VPN"): v1 matched the wrong process with a confident score;
v2 opens **P08 Remote Access**, matched on "vpn", confidence 60 %.

Tag `v2-after-fix` is set only after the diff `697324a..67baeda` has been reviewed (see ADR-01).
