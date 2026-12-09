# AI use and engineering judgment

## AI in development vs. AI in the product
Atos Compass itself contains **no AI at runtime**. Matching is deterministic, rule-based keyword
scoring in `prototype/index.html` (`matchRequest()`), so every result can be traced to the keywords
that fired. AI tools were used only **during development** (planning, code drafts, test drafts,
documentation). Every AI output listed below was reviewed by a team member and verified with the
Robot Framework suite or by manual review.

> Entries marked **missing** must be filled in by the named member with the real prompt, the real
> AI output and their own decision. Nothing on this page may be invented.

## Imara (versioning, documentation, release)
- **AI generated:** project plan and task split (`docs/PROJEKTPLAN_TODO.md`), repository restructure
  and templates (PR #2), GitHub Actions workflow `robot-tests.yml`, ADR/evidence drafts (ATOS-07) — Claude Code.
- **Revised / rejected:** **missing** — Imara adds one real suggestion she changed or rejected
  (prompt, AI output, her decision, reason).
- **Verified by:** CI run 48277801734 reproduced the expected v1 result (11 passed / 4 failed); PR #2 reviewed before merge.

## Malik (driver, fix issue #1)
*Source: Malik's answer in issue #21 (09.12.2026), summarised.*
- **AI tool:** GitHub Copilot (Copilot SDK in VS Code). **Prompts: missing** – #21 says "the following texts are the original task prompts", but no prompt text follows (checked 09.12.2026, 12:55).
- **AI generated:**
  - `37b137b` fix: one shared keyword list with reduced weight for "access to", "home office", "hours";
    whole-word matching; "won't turn on" added to P09. Malik notes the diff was broader than described:
    it also removed the out-of-scope text, the "further concerns" hint and the regression view that Annika's alternative 67baeda had added (none of them were in v1), and changed the logo path.
  - `a291c7b`: ten regression inputs with expected/actual/PASS-FAIL view; original ten requests and 9/10 rule unchanged.
  - `1ba552c` refactor: clearer names, single normalisation, unused state removed.
- **Revised / rejected:** the AI proposed switching to event delegation and adding extra input-type checks
  during the refactor → **not implemented**, because the text inputs and the existing empty/short-input
  boundaries did not need it and it would have widened the refactor. Malik states this as his own decision (#21: "I decided not to implement").
- **Verified by:** locally – Evidence view 10/10, regression table 10/10 (0 FAIL), Robot suite 15/15
  (`python -m robot --outputdir <temp> tests`), category navigation and browser console checked.
  Malik did not check CI himself; it is green: [run 48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) on 1ba552c.
- **Engineering judgment visible:** Malik corrected his own first commit description, which understated the change.
- Earlier drafts in `archive/malik-drafts-2026-12-09/` (v2 draft only added `.hide{display:none!important}`, still 11/4) were not used.

## Mehmet (tests, CI, review)
- **AI generated:** **missing** (Robot suite `tests/compass.robot`, `tests/CompassBrowser.py`?)
- **Revised / rejected:** **missing**
- **Verified by:** **missing**

## Annika (usability AC-02, slides, demo; alternative fix 2df9d64 / 67baeda)
- **AI generated:** **missing** — who/what generated the `strong`/`ctx` rule set and the regression panel?
- **Revised / rejected:** **missing**
- **Verified by:** CI runs 48279239283 and 48279905904 (15/15 passed). Rejected as v2 in favour of the smaller change 37b137b (ADR-01 option 2).

## Rules we followed
1. No AI output is merged without a human reading the diff.
2. Every code change is checked by the automated suite before and after.
3. AI suggestions that conflict with the evidence are rejected and documented here.
