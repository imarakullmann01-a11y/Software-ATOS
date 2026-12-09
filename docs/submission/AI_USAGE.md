# AI use and engineering judgment

## AI in development vs. AI in the product
Atos Compass itself contains **no AI at runtime**. Matching is deterministic, rule-based keyword
scoring in `prototype/index.html` (`matchRequest()`), so every result can be traced to the keywords
that fired. AI tools were used only **during development** (planning, code drafts, test drafts,
documentation). Every AI output listed below was reviewed by a team member and verified with the
Robot Framework suite or by manual review.

> Entries marked **missing** must be filled in by the named member with the real prompt, the real
> AI output and their own decision. Nothing on this page may be invented.

## Imara (project lead)
- **AI generated:** project plan and task split (`docs/PROJEKTPLAN_TODO.md`), repository restructure
  and templates (PR #2), GitHub Actions workflow `robot-tests.yml`, ADR/evidence drafts (ATOS-07) — Claude Code.
- **Revised / rejected:** **missing** — e.g. a suggestion that was changed after review
  (candidate: the proposal to tag the *current* `main` as `v1-before-fix` was rejected because `main` already contained v2; the tag belongs on 697324a).
- **Verified by:** CI run 48277801734 reproduced the expected v1 result (11 passed / 4 failed); PR #2 reviewed before merge.

## Malik (driver, fix issue #1)
- **AI generated:** **missing** (drafts in `archive/malik-drafts-2026-12-09/`)
- **Revised / rejected:** **missing** — the v2 draft only added `.hide{display:none!important}` and still scored 11/4, so it was not used as the fix.
- **Verified by:** Robot suite run on the drafts (11 passed / 4 failed).

## Mehmet (tests, CI, review)
- **AI generated:** **missing** (Robot suite `tests/compass.robot`, `tests/CompassBrowser.py`?)
- **Revised / rejected:** **missing**
- **Verified by:** **missing**

## Annika (usability AC-02, slides, demo; v2 change in 2df9d64 / 67baeda)
- **AI generated:** **missing** — who/what generated the `strong`/`ctx` rule set and the regression panel?
- **Revised / rejected:** **missing**
- **Verified by:** CI runs 48279239283 and 48279905904 (15/15 passed). Human review of the diff still missing (see ADR-01).

## Rules we followed
1. No AI output is merged without a human reading the diff.
2. Every code change is checked by the automated suite before and after.
3. AI suggestions that conflict with the evidence are rejected and documented here.
