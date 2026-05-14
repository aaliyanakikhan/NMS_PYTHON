*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Dropdown handling demo

*** Test Cases ***
Dropdown Handling Test
    Open Browser    https://the-internet.herokuapp.com/dropdown    chrome
    Maximize Browser Window

    # Select Option 2 by label
    Select From List By Label    id=dropdown    Option 2
    Sleep    3s
    ${value}=    Get Selected List Label    id=dropdown
    Should Be Equal    ${value}    Option 2

    # Select Option 1 by value
    Select From List By Value    id=dropdown    1
    Sleep    3s
    ${value2}=    Get Selected List Label    id=dropdown
    Should Be Equal    ${value2}    Option 1

    Capture Page Screenshot    dropdown_test.png
    Sleep    5s
    Close Browser
