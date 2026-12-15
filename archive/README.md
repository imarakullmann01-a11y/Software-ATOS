# Archive

`selenium-tests-v0/` is the first SeleniumLibrary test draft (before Lecture 4).
It is replaced by `tests/` (Playwright-based, 15 automated cases) and is kept only
for traceability. It is not run in CI.

`malik-drafts-2026-12-09/` holds two uploads from 09.12. (`prototyp_v1/`, `prototyp_v2/`).
They are an earlier, green-themed version of the prototype, not the tested `prototype/index.html`
(sha256 `da958ba0e516…`). The only difference between the two drafts is the CSS rule
`.hide{display:none!important}`. Checked on 09.12. with `robot --variable URL:file://…/v2_Atos_Compass_Prototype.html tests/`:
15 tests, 11 passed, 4 failed, so TC-10 and TC-11 (issue #1) still fail. The fix for issue #1 belongs in
`prototype/index.html` on a branch with a pull request, so that v1 and v2 are the same path in two commits (Lecture 3).

`planning/` holds the old German team plan (`PROJEKTPLAN_TODO.md`, obsolete since 15.12.2026) and the
midpoint run instruction (`run-instruction.pdf`, describes v1). Both are kept only for history; the current
procedure is `docs/verification/usability-AC-02.md`.
