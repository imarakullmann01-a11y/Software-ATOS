*** Settings ***
Documentation     Core workflow cases from docs/run-instruction.md (cases 1-6 + automated check).
Library           SeleniumLibrary
Resource          common.resource
Suite Setup       Open Compass
Suite Teardown    Close All Browsers
Test Setup        Go To    ${URL}

*** Test Cases ***
Case 1 Match Shows Verified Record And Opens Mock Tool
    [Tags]    case1
    Search For    I need a new laptop
    Element Text Should Be    ${PROCESS_BADGE}    P01
    Element Should Contain    id:rec    Prerequisites
    Element Should Contain    id:rec    Next steps
    Element Should Contain    id:rec    Atos Hardware Shop (mock)
    Click Button    id:confirm
    Wait Until Element Is Visible    id:modal
    Element Should Contain    id:modal    MOCK – no real system

Case 2 Ambiguous Request Shows No Record
    [Tags]    case2
    Search For    I need to claim my travel costs
    Element Should Contain    id:result    fits more than one process
    Element Should Contain    id:result    Expenses / Business Travel
    Page Should Not Contain Element    id:rec

Case 3 No Match Never Invents Instructions
    [Tags]    case3
    Search For    help
    Element Should Contain    id:result    No verified match found
    Page Should Not Contain Element    id:rec

Case 4 Empty Request Is Rejected
    [Tags]    case4
    Search For    ${EMPTY}
    Element Should Contain    id:result    Please enter a request first.
    Page Should Not Contain Element    id:rec

Case 5 Category Path Opens Record Directly
    [Tags]    case5
    Click Button    id:nCat
    Click Button    css:#catGrid button[data-id="P05"]
    Wait Until Element Is Visible    id:rec
    Element Text Should Be    ${PROCESS_BADGE}    P05
    Element Should Contain    id:rec    Opened from category list

Case 6 Not What I Meant Returns To Category Selection
    [Tags]    case6
    Search For    I need a new laptop
    Click Button    id:notMine
    Page Should Not Contain Element    id:rec
    Element Should Contain    id:result    rephrase your request or select a category

Built-in Functional Check Passes
    [Tags]    automated
    Click Button    id:nEv
    Click Button    id:runTests
    Wait Until Element Is Visible    id:testOut
    Element Should Contain    id:testOut    10/10 correct IDs
    Element Should Contain    id:testOut    Decision: PASS
