*** Settings ***
Documentation     Functional check (AC1): a request in everyday language opens the correct
...               verified process record. T01-T10 = original labelled requests.
...               T11-T12 = new unseen requests from issue #1 (expected to FAIL on v1).
Library           SeleniumLibrary
Resource          common.resource
Suite Setup       Open Compass
Suite Teardown    Close All Browsers
Test Setup        Go To    ${URL}
Test Template     Request Should Open Process

*** Test Cases ***                                              REQUEST                                                              EXPECTED
T01 Laptop                                                      I need a new laptop for my project                                   P01
    [Tags]    labelled
T02 Password                                                    I forgot my password and I'm locked out                              P02
    [Tags]    labelled
T03 Salesforce                                                  How do I get access to Salesforce?                                   P03
    [Tags]    labelled
T04 Vacation                                                    I want to take two weeks of vacation in July                         P04
    [Tags]    labelled
T05 Expenses                                                    I have receipts from a taxi and need to get my money back            P05
    [Tags]    labelled
T06 Business trip                                               I have to visit a customer in Munich and need a train and hotel      P06
    [Tags]    labelled
T07 Working hours                                               Where do I book my working hours for this week?                      P07
    [Tags]    labelled
T08 VPN from home                                               I want to connect to the company network from home with VPN          P08
    [Tags]    labelled
T09 Outlook crash                                               Outlook keeps crashing and shows an error                            P09
    [Tags]    labelled
T10 Certification                                               I would like to attend a certification training                      P10
    [Tags]    labelled
T11 VPN access (issue 1)                                        I need access to the VPN                                             P08
    [Tags]    unseen    issue-1
T12 Laptop for training (issue 1)                               Can I get a laptop for my training course?                           P01
    [Tags]    unseen    issue-1
