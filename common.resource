*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${URL}              file://${EXECDIR}/index.html
${BROWSER}          headlesschrome
${PROCESS_BADGE}    css:#rec span.badge:first-child

*** Keywords ***
Open Compass
    Open Browser    ${URL}    ${BROWSER}
    Set Window Size    1280    900
    Set Selenium Timeout    5s

Search For
    [Arguments]    ${request}
    Input Text    id:q    ${request}
    Click Button    css:#form button[type="submit"]

Request Should Open Process
    [Arguments]    ${request}    ${expected}
    Search For    ${request}
    Wait Until Element Is Visible    id:rec    error=No process record shown for "${request}" (ambiguous or no match).
    ${actual}=    Get Text    ${PROCESS_BADGE}
    Should Be Equal    ${actual}    ${expected}    msg=Request "${request}": expected ${expected}, got ${actual}.    values=False
