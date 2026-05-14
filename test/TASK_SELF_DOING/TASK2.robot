*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Drag and drop demo

*** Test Cases ***
Drag And Drop Test
    Open Browser    https://the-internet.herokuapp.com/drag_and_drop    chrome
    Maximize Browser Window

    # Drag column A onto column B
    Drag And Drop    id=column-a    id=column-b

    # Verify the header text of column A has changed
    ${header}=    Get Text    xpath=//*[@id='column-a']/header
    Should Be Equal    ${header}    B

    Capture Page Screenshot    drag_and_drop.png
    Close Browser
