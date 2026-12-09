# Traceability matrix (AC → method → test case → verdict per revision → evidence)

| Criterion | Method | Level | Cases | v1-before-fix | v2-after-fix | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| AC-01 | Dynamic testing | System + component | TC-01 – TC-09 | PASS | … | Evidence/v1/run1, run2 |
| AC-01 (risk) | Dynamic testing | System | TC-10 – TC-13 | FAIL 4/4 | … | Evidence/v1/…/screens TC-10 – TC-13 |
| AC-02 | Dynamic testing with users | System + component | TC-14 – TC-16 | OPEN (16 blocked) | … | docs/verification/usability-AC-02.md |
