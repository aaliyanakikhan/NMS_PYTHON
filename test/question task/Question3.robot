**Q3 AddSuiteSetupandSuiteTeardownthatlog'SuiteStarted'and'SuiteEnded'.AddTestTags:regression.
        *** Settings ***
Library    SeleniumLibrary
Suite Setup    Log    SuiteStarted
Suite Teardown    Log    SuiteEnded

*** Variables ***
${NUM1}    10
${NUM2}    20

*** Test Cases ***
Add Two Numbers From Variables
    [Tags]    regression
    ${result}=    Evaluate    ${NUM1} + ${NUM2}
    Should Be Equal As Integers    ${result}    30
