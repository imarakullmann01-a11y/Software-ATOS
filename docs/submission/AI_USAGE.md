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
- **AI tools:** Claude (claude.ai chat, 23.11.–15.12.2026) and Claude Code (repository work).
- **AI generated:**
  - Project plan, task split and repository structure (`docs/PROJEKTPLAN_TODO.md`, PR #2), GitHub Actions
    workflow `robot-tests.yml`, ADR/evidence drafts (ATOS-07) — Claude Code.
  - Midpoint material: run instruction (`docs/verification/run-instruction.pdf`), text of issue #1,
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
**Original prompts**
  Prompt 1: Develop the Application
Build the application.
Prompt 2: Provide Project Files
Give me the ZIP file.
Prompt 3: Troubleshooting
Nothing works. Find the error and give me the Git commit message. I can't click on anything.
Prompt 4: Integrate Atos Design
Now integrate the Atos design. You already have the Atos logos, branding, and colors.
Prompt 5: Create Git Commit
Give me a Git commit message.
Prompt 6: Create Development Tickets
The ZIP file contains the current state of the project, and the PDF contains the evaluation criteria.
We are working on this project as a team. Create precise development tickets for the solution so that each team member can independently give their assigned ticket to an AI and have it implemented.
Do you need any additional information before creating the tickets?
Prompt 7: Distribute Tasks Equally
Distribute the tasks equally based on workload. Everyone is working with GitHub. Our goal is to achieve the highest possible grade.
Prompt 8: Create GitHub Issues
Give me only my assigned GitHub issues, written exactly as I should enter them on GitHub.
Prompt 9: Evaluate the Completed Project
Once all these tickets are completed, what will the project look like?

## Mehmet (tests, CI, review)
- **AI generated:** **missing** (Robot suite `tests/compass.robot`, `tests/CompassBrowser.py`?)
- **Revised / rejected:** **missing**
- **Verified by:** **missing**

## Annika (usability AC-02, slides, demo; alternative fix 2df9d64 / 67baeda)
**Tools used:** [TOOL, e.g. Claude / ChatGPT / GitHub Copilot]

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
changes for ATOS-10 to ATOS-12 [and other issues]. I checked the presentation and
the script for correctness against the repository and our documentation.




## Rules we followed
1. No AI output is merged without a human reading the diff.
2. Every code change is checked by the automated suite before and after.
3. AI suggestions that conflict with the evidence are rejected and documented here.
