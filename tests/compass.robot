*** Settings ***
Documentation     Verification suite for Atos Compass, core workflow "Find the right process".
...               Source of truth: prototype/index.html (prototype v1, tag v1-before-fix).
...               Setup once: pip install robotframework playwright && playwright install chromium
...               Run:  robot --outputdir results tests/
...               Other URL (e.g. GitHub Pages):  robot --variable URL:https://<user>.github.io/<repo>/ --outputdir results tests
Library           CompassBrowser.py    # Playwright-based; same keyword names as SeleniumLibrary
Suite Setup       Open Compass Browser
Suite Teardown    Close All Browsers
Test Setup        Go To    ${URL}
Test Teardown     Capture Page Screenshot    screens/${TEST NAME}.png

*** Variables ***
${URL}            file://${CURDIR}/../prototype/index.html
${BROWSER}        headlesschrome
${OPTIONS}        add_argument("--no-sandbox");add_argument("--window-size=1280,1100")

*** Test Cases ***
# ---------- AC-01 Function: cases 1-6 of the run instruction (system level) ----------
TC-01 Normal match shows verified record
    [Tags]    AC-01    system    normal
    Submit Request    I need a new laptop
    Element Should Contain    id:rec    P01
    Element Should Contain    id:rec    Request a laptop or hardware
    Element Should Contain    id:rec    confidence 70%
    Element Should Contain    id:rec    Prerequisites
    Element Should Contain    id:rec    Next steps
    Element Should Contain    id:rec    Destination
    Click Button    id:confirm
    Wait Until Element Is Visible    id:modal
    Element Should Contain    id:modal    Atos Hardware Shop (mock)

TC-02 Ambiguous request asks back
    [Tags]    AC-01    system    adverse
    Submit Request    I need to claim my travel costs
    Element Should Contain    id:result    fits more than one process
    Element Should Contain    id:result    Expenses / Business Travel
    Page Should Not Contain Element    id:rec
    Category Chips Should Be Offered

TC-03 No match never invents instructions
    [Tags]    AC-01    system    adverse
    Submit Request    help
    Element Should Contain    id:result    Atos Compass never invents instructions
    Page Should Not Contain Element    id:rec
    Category Chips Should Be Offered

TC-04 Empty input and length boundary 2 vs 3
    [Tags]    AC-01    system    adverse    boundary
    Submit Request    ${EMPTY}
    Element Should Contain    id:result    Please enter a request first.
    Submit Request    ab
    Element Should Contain    id:result    Please enter a request first.
    Submit Request    abc
    Element Should Contain    id:result    No verified match found
    Page Should Not Contain Element    id:rec

TC-05 Category path opens record without confidence
    [Tags]    AC-01    system    normal
    Click Button    id:nCat
    Click Button    css:#catGrid button[data-id="P06"]
    Element Should Contain    id:rec    P06
    Element Should Contain    id:rec    Opened from category list
    Element Should Not Contain    id:rec    confidence

TC-06 Correction returns to step 1
    [Tags]    AC-01    system    adverse
    Submit Request    I need a new laptop
    Click Button    id:notMine
    Page Should Not Contain Element    id:rec
    Category Chips Should Be Offered
    Element Text Should Be    css:#flow div.act b    1 DESCRIBE

# ---------- AC-01 Function: automated check and its decision rule (component level) ----------
TC-07 Automated check with 10 labelled requests
    [Tags]    AC-01    component    normal
    Click Button    id:nEv
    Click Button    id:runTests
    Element Should Contain    id:testOut    10/10 correct IDs
    Element Should Contain    id:testOut    Decision: PASS
    ${fails}=    Get Element Count    css:#testOut td.fail
    Should Be Equal As Integers    ${fails}    0

TC-08 Decision boundary 9 of 10 passes, 8 of 10 fails
    [Tags]    AC-01    component    boundary
    # Expected IDs are changed in memory only; the page reloads before the next test.
    Execute Javascript    TESTS[0][2]="P99";
    Click Button    id:nEv
    Click Button    id:runTests
    Element Should Contain    id:testOut    9/10 correct IDs – Decision: PASS
    Execute Javascript    TESTS[1][2]="P99";
    Click Button    id:runTests
    Element Should Contain    id:testOut    8/10 correct IDs – Decision: FAIL

# ---------- AC-01 Function: equivalence classes and risk scenarios outside the 10 requests ----------
TC-09 German request (language class)
    [Tags]    AC-01    system    normal
    Request Should Open Process    Passwort gesperrt    P02

TC-10 Risk: VPN access request (issue 1)
    [Tags]    AC-01    system    risk
    Request Should Open Process    I need access to the VPN    P08

TC-11 Risk: two topics, laptop for home office
    [Tags]    AC-01    system    risk
    Request Should Open Process    I need a new laptop for home office    P01

TC-12 Risk: out-of-scope question must not match
    [Tags]    AC-01    system    risk
    Submit Request    What are the canteen opening hours?
    Element Should Contain    id:result    No verified match found

TC-13 Risk: clear incident without a listed keyword
    [Tags]    AC-01    system    risk
    Request Should Open Process    my computer won't turn on    P09

# ---------- AC-02 Quality: measurement flow and decision rule ----------
TC-14 Timed run records correct P01 action
    [Tags]    AC-02    system    normal
    Click Button    id:nEv
    Click Button    id:tStart
    Click Button    id:nHome
    Submit Request    I need a laptop for a new project
    Click Button    id:confirm
    Click Button    id:mClose
    Click Button    id:nEv
    Element Should Contain    id:usOut    Selected P01 (correct)
    Element Should Contain    id:usOut    1/1
    Element Should Contain    id:usOut    needs 5 participants (4 to go)

TC-15 Success rule boundaries 60.0 s vs 60.1 s and 4 of 5
    [Tags]    AC-02    component    boundary
    Click Button    id:nEv
    # 59.9 s, 60.0 s, 60.1 s, correct but helped, wrong action
    Set Runs    [[59900,1,0],[60000,1,0],[60100,1,0],[30000,1,1],[20000,0,0]]
    Run Success Should Be    1    yes
    Run Success Should Be    2    yes
    Run Success Should Be    3    no
    Run Success Should Be    4    no
    Run Success Should Be    5    no
    Element Should Contain    id:usOut    2/5 successful
    Element Should Contain    id:usOut    Decision: FAIL
    Set Runs    [[10000,1,0],[20000,1,0],[30000,1,0],[60000,1,0],[60100,1,0]]
    Element Should Contain    id:usOut    4/5 successful
    Element Should Contain    id:usOut    Decision: PASS
    Set Runs    [[10000,1,0],[20000,1,0],[30000,1,0],[60100,1,0],[60100,1,0]]
    Element Should Contain    id:usOut    3/5 successful
    Element Should Contain    id:usOut    Decision: FAIL

*** Keywords ***
Open Compass Browser
    Open Browser    ${URL}    ${BROWSER}    options=${OPTIONS}

Submit Request
    [Arguments]    ${text}
    Click Button    id:nHome
    Input Text    id:q    ${text}
    Click Button    css:#form button[type="submit"]

Category Chips Should Be Offered
    ${n}=    Get Element Count    css:#result .chip
    Should Be Equal As Integers    ${n}    10

Request Should Open Process
    [Arguments]    ${text}    ${expected}
    Submit Request    ${text}
    Page Should Contain Element    id:rec    message=No record shown for "${text}" (expected ${expected})
    ${badge}=    Get Text    css:#rec .badge
    Should Be Equal    ${badge}    ${expected}    msg="${text}" opened ${badge}, expected ${expected}

Set Runs
    [Arguments]    ${list}
    Execute Javascript    runs.length=0; ${list}.forEach(r=>runs.push({ms:r[0],action:"injected",correct:!!r[1],helped:!!r[2]})); renderRuns();

Run Success Should Be
    [Arguments]    ${row}    ${expected}
    ${r}=    Evaluate    ${row} + 1
    Element Text Should Be    xpath:(//div[@id="usOut"]//tr)[${r}]/td[5]    ${expected}
