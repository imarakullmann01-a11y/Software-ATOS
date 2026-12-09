# Traceability matrix (AC → method → test case → verdict per revision → evidence)

## Run summary

| Criterion | Method | Cases | v1-before-fix | v2-after-fix | Evidence |
| --- | --- | --- | --- | --- | --- |
| AC-01 (functional suite) | Dynamic testing, system + component | TC-01 – TC-13 | 9/13 passed; TC-10 – TC-13 failed | 13/13 passed | [v1 run 1 report](../../Evidence/v1/run1/report.html), [v1 run 2 report](../../Evidence/v1/run2/report.html), [v2 run 1 report](../../Evidence/v2/run1/report.html), [v2 run 2 report](../../Evidence/v2/run2/report.html) |
| AC-02 (automated decision checks) | Dynamic testing, component | TC-14 – TC-15 | 2/2 passed | 2/2 passed | Reports linked above |
| AC-02 (first-time user usability) | Manual usability study | TC-16 | NOT RUN | NOT RUN | [AC-02 session record](./usability-AC-02.md) |
| Full automated suite | Robot Framework | TC-01 – TC-15 | 11 passed, 4 failed | 15 passed, 0 failed | Reports and logs linked above; screenshots under each run's `screens/` |

## Regression cases (D-1 – D-4)

| Test / AC | Input | Expected result | Actual v1 (run 1 and run 2) | Actual v2 (run 1 and run 2) | Screenshot evidence |
| --- | --- | --- | --- | --- | --- |
| TC-10 / AC-01 / D-1 | `I need access to the VPN` | Open P08, Remote Access | FAIL: opened P03, Software Access | PASS: opened P08 | [v1](../../Evidence/v1/run1/screens/TC-10_Risk_VPN_access_request_issue_1.png) · [v2](../../Evidence/v2/run2/screens/TC-10_Risk_VPN_access_request_issue_1.png) |
| TC-11 / AC-01 / D-2 | `I need a new laptop for home office` | Open P01, IT Hardware | FAIL: opened P08, Remote Access | PASS: opened P01 | [v1](../../Evidence/v1/run1/screens/TC-11_Risk_two_topics_laptop_for_home_office.png) · [v2](../../Evidence/v2/run2/screens/TC-11_Risk_two_topics_laptop_for_home_office.png) |
| TC-12 / AC-01 / D-3 | `What are the canteen opening hours?` | No verified match; do not show a record | FAIL: incorrectly opened P07, Working Time | PASS: no verified match found | [v1](../../Evidence/v1/run1/screens/TC-12_Risk_out-of-scope_question_must_not_match.png) · [v2](../../Evidence/v2/run2/screens/TC-12_Risk_out-of-scope_question_must_not_match.png) |
| TC-13 / AC-01 / D-4 | `my computer won't turn on` | Open P09, IT Support | FAIL: no record shown | PASS: opened P09 | [v1](../../Evidence/v1/run1/screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png) · [v2](../../Evidence/v2/run2/screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png) |

Both historical v1 runs report the same 11/15 result and the same four regression failures. The v2 run 1 and the independent local v2 run 2 each report 15/15 passed. The v1 evidence is retained unchanged.

## Reproducibility

The independent v2 run 2 was executed on Windows on 2026-12-09 with Python 3.13.7, Robot Framework 7.5.1, Playwright 1.63.0 and Chromium 153.0.8010.12. The tested `prototype/index.html` SHA-256 was `8650CB78B35052A86CA2B7A958785C8761541FD667F0E7E3A2BA152818A80D8D`.

Command:

```powershell
robot --outputdir Evidence/v2/run2 tests/
```

The run produced 15 screenshots, `report.html`, `log.html` and `output.xml` in `Evidence/v2/run2/`. Use a new run directory for subsequent evidence; do not overwrite historical runs.
