# AI use and engineering judgment

## AI in development vs. AI in the product
Atos Compass itself contains **no AI at runtime**. Matching is deterministic, rule-based keyword
scoring in `prototype/index.html` (`matchRequest()`), so every result can be traced to the keywords
that fired. AI tools were used only **during development** (planning, code drafts, test drafts,
documentation). Every AI output listed below was reviewed by a team member and verified with the
Robot Framework suite or by manual review.

> Each section is based on the member's own statement (issue #21 for Malik, #22 for Mehmet, Annika's
> own text). Nothing on this page is invented; where a detail was not provided, this is stated.

## Imara (versioning, documentation, release)
- **AI tools:** Claude (claude.ai chat, 23.11.–15.12.2026) and Claude Code (repository work).
- **AI generated:**
  - Project plan, task split and repository structure (`archive/planning/PROJEKTPLAN_TODO.md`, PR #2), GitHub Actions
    workflow `robot-tests.yml`, ADR/evidence drafts (ATOS-07) — Claude Code.
  - Midpoint material: run instruction (`archive/planning/run-instruction.pdf`), text of issue #1,
    first Robot/Selenium test draft (now in `archive/`) — Claude chat.
  - Lecture 4: drafts for the matrix exercise (slide 21) and a review of our verification suite
    (missing criteria from the project brief, missing commit ID, debatable expectation in TC-13).
- **Example prompt (07.12.2026, translated from German):** "Do the task based on what we know,
  in detail for our project; question it critically and ask me follow-up questions."
- **Revised / rejected:** For the matrix exercise (Lecture 4, slide 21) the AI first produced a matrix
  that split our single text field into "content" × "language". I **rejected** it after the lecturer
  made clear he wanted X and Y as input classes like on slides 14–19. A second AI version
  (request length × number of processes) was also not used. The team kept Annika's version
  (X = intended process, Y = number of processes with a keyword hit) and I used the AI only to
  **review** it. From that review I accepted two corrections: case C expected "ask back" instead of
  a hint the prototype cannot show, and case D accepts P09 *or* P01 because P01 contains the keyword
  "computer kaputt". I also removed the claim that the matrix "covers the boundary analysis",
  because it only covers values just outside the valid range.
- **Verified by:** Every AI statement about prototype behaviour was checked by running the request
  against `matchRequest()` before it went into a document. The results matched the Robot runs
  (v1: TC-10 – TC-13 fail, CI run 48277801734: 11 passed / 4 failed). Requirements were checked
  against the slides (L4 slide 21, L5 slide 14) and the lecturer's feedback in class, not against the
  AI's summary of them.
- **Engineering judgment visible:** I did not accept the first, formally correct answer when it did not
  match what the lecturer asked for, and I kept the team's own matrix instead of replacing it with the AI's.

## Malik (driver, fix issue #1)
*Source: Malik's answer in issue #21 (09.12.2026), summarised.*

- **AI tool:** GitHub Copilot (Copilot SDK in VS Code)
- **AI generated:**
  - `37b137b` fix: reduced weight for the general phrases "access to", "home office" and "hours";
    keywords only match as whole words; "won't turn on" added to P09.
    Malik notes the diff was broader than his commit message said: it also removed the out-of-scope text,
    the "further concerns" hint and the regression view that Annika's alternative `67baeda` had added
    (none of them were in v1), and it changed the logo path.
  - `a291c7b`: regression view with ten extra inputs (expected / actual / PASS-FAIL); the original
    ten requests and the 9/10 rule were not changed.
  - `1ba552c` refactor: clearer names, one shared text normalisation, unused state removed.
- **Revised / rejected:** During the refactor, Copilot proposed switching to event delegation and adding
  extra input-type checks. Malik **did not implement** this: the text inputs and the existing
  empty/short-input boundaries did not need it, and it would have made the refactor bigger and harder
  to review (#21: "I decided not to implement").
- **Verified by:** locally – Evidence view 10/10, regression view 10/10 (0 FAIL), Robot suite 15/15
  (`python -m robot --outputdir <temp> tests`), category navigation and browser console checked.
  CI is green on the demo version: [run 48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) on `1ba552c`.
- **Engineering judgment visible:** Malik corrected his own first commit description, which understated
  the change. A side effect of the whole-word rule (plural forms such as "laptops" no longer match) was
  found later in review #20 and is documented as a known limitation.
- **Not used:** earlier drafts in `archive/malik-drafts-2026-12-09/` (the v2 draft only added
  `.hide{display:none!important}` and still failed 4 tests).

**Original prompts (as given by Malik in #21):**
1. *Develop the application:* "Build the application."
2. *Provide project files:* "Give me the ZIP file."
3. *Troubleshooting:* "Nothing works. Find the error and give me the Git commit message. I can't click on anything."
4. *Integrate Atos design:* "Now integrate the Atos design. You already have the Atos logos, branding, and colors."
5. *Create Git commit:* "Give me a Git commit message."
6. *Create development tickets:* "The ZIP file contains the current state of the project, and the PDF contains the evaluation criteria. We are working on this project as a team. Create precise development tickets for the solution so that each team member can independently give their assigned ticket to an AI and have it implemented. Do you need any additional information before creating the tickets?"
7. *Distribute tasks equally:* "Distribute the tasks equally based on workload. Everyone is working with GitHub. Our goal is to achieve the highest possible grade."
8. *Create GitHub issues:* "Give me only my assigned GitHub issues, written exactly as I should enter them on GitHub."
9. *Evaluate the completed project:* "Once all these tickets are completed, what will the project look like?"

## Mehmet (tests, CI, review)
*Source: Mehmet's answer in issue #22, summarised. Full prompts for ATOS-04 – 06 are in #22.*

- **AI tool:** GitHub Copilot in VS Code (Copilot SDK).
- **Prompts (short):** ATOS-04 "Audit and repair the existing Robot Framework verification suite … Preserve
  original test intent … Do not weaken assertions"; ATOS-05 "Review and complete GitHub Actions workflow …
  Never hide failing tests"; ATOS-06 "Create reproducible before-and-after verification record … Do not
  fabricate results."
- **AI generated:** local changes to `tests/compass.robot`, `tests/CompassBrowser.py` and `tests/README.md`
  (local URL conversion, screenshot naming), a workflow artifact check, and drafts of the ATOS-06
  traceability text. **These code changes were not merged into `main`**; the suite on `main` is unchanged.
  His `tests/README.md` claims about URL handling were corrected in PR #28, and his traceability upload,
  which had overwritten Annika's version, was restored in PR #28.
- **Revised / rejected:** A review suggested Robot `Evaluate` keywords for URL conversion and screenshot
  naming; he put the logic into `CompassBrowser.py` instead and kept all original assertions.
- **Verified by:** independent run on his own Windows machine (Python 3.13.7, Robot Framework 7.5.1,
  Playwright 1.63.0): 15 passed / 0 failed on the demo version `1ba552c` → `Evidence/v2/run2`
  (`report.html` checked against the upload by Imara, #17). An intentional-failure probe returned exit code 1.
- **Engineering judgment visible:** in review #20 he found that whole-word matching stops plural forms
  ("laptops", "applications", "trainings") from matching, a defect the green suite did not show. It is
  documented as a known limitation (README, ADR-01).

## Annika (usability AC-02, slides, demo; alternative fix 2df9d64 / 67baeda)
**Tools used:** not named by Annika by 15.12.2026

**What the AI generated**
- Parts of the presentation slides (first drafts of structure and wording)
- Parts of the presentation script (first draft, which I then revised)
- Code or test suggestions for ATOS-10 to ATOS-12

**What I did myself**
- I created the presentation and the script. I used AI for some parts, then reviewed, adjusted and completed everything myself.
- I worked on my assigned issues ATOS-10, ATOS-11 and ATOS-12.
- I also took over other issues, including ATOS-04 to ATOS-06.
- I ran the tests and also checked them manually to make sure the features behave as expected.
- I reviewed every AI suggestion before using it and kept or rewrote it based on that review.

**Revised / rejected:** I rejected several AI suggestions because they were too
complex to understand and maintain, or did not fit our setup (tools, structure and
workflow already defined in the repository). In those cases I kept the simpler solution
or rewrote the content myself so that I could explain and check every part.

**Verified by:** Automated tests and manual testing of the
changes for ATOS-10 to ATOS-12 and ATOS-04 to ATOS-06. I checked the presentation and
the script for correctness against the repository and our documentation.




## Rules we followed
1. No AI output goes into the repository without a team member reading it. Some documentation commits
   went directly to `main` without a pull request; code changes to `prototype/` went through pull requests.
2. Every code change is checked by the automated suite before and after.
3. AI suggestions that conflict with the evidence are rejected and documented here.
