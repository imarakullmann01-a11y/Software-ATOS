# Release decision for the demo (16.12.2026)

**Demo version:** tag **`v2-after-fix`** = commit **`1ba552c`** (fix 37b137b + regression view a291c7b + refactor)
**Fallback:** tag **`v1-before-fix`** = commit `697324a`
**Status of this decision:** final, 15.12.2026

| Criterion | Evidence | Met? |
| --- | --- | --- |
| Core scenario passes (TC-01 – TC-09, TC-07 10/10) | CI [48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) on 1ba552c · `Evidence/v2/demo-1ba552c` (15/15) | ✅ yes |
| Issue #1 fixed (TC-10, TC-11) and D-3, D-4 (TC-12, TC-13) | same run: 15/15 passed; v1 run [48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734): 11 passed / 4 failed | ✅ yes |
| Regression: no previously passing test fails | TC-01 – TC-09, TC-14, TC-15 pass on v1 and v2 | ✅ yes |
| Change reviewed by a second person | review of 697324a..1ba552c against AC-01 in #20 (Mehmet); finding: plural forms, accepted as known limitation | ✅ yes |
| Tagged version runs from the README instructions | second run by another team member: `Evidence/v2/run2` (tested 1ba552c) | ✅ yes |
| Rollback target exists | tag `v1-before-fix` on 697324a | ✅ yes |
| AC-02: ≥ 4/5 first-time users confirm P01 within 60 s | `docs/verification/usability-AC-02.md` | ⏳ open – see below |

**Decision: ready for the demo with known limitations.** All automated criteria, the review and the
reproduction support v2. The fix concerns AC-01; AC-02 is a separate usability criterion. Following our
rule from 09.12., v2 is demoed even if AC-02 is open or fails, and the usability result is presented as
a finding, not hidden.

**Why we demo v2 despite known limitations:** none of the limitations makes the main scenario fail or
shows a wrong process with high confidence. They lead to "no match", and the category list remains a
safe fallback. A wrong confident match (the original defect) was the risk we had to remove first.

**Note on `main`:** `main` contains two later changes (#26 logo path, #27 refactor) that were merged after
the tests on 1ba552c. They are **not** part of the demo version.

**What evidence would change this decision:**
- a CI or local run on `v2-after-fix` with a different verdict than 15/15 → investigate before the demo
- any of TC-01 – TC-09 failing → roll back to `v1-before-fix` and show D-1 – D-4 as known defects
- AC-02 with fewer than 4/5 successful users → still demo v2, report AC-02 as not met

**Known limitations / signal for the next iteration:**
- Only three context keywords down-weighted ("access to", "home office", "hours"); new generic phrases can cause wrong matches again
- Plural forms not recognised since the whole-word fix 37b137b ("laptops", "applications", "trainings"); found in review #20, accepted for the demo; fix candidate: keyword + "s"/"es"
- Synonyms (computer, PC, Rechner, MacBook) not recognised
- Only Chromium tested; TC-08 and TC-15 inject test data in memory
- Process: v2 commits went directly to `main`; from #26 on, changes go through pull requests
