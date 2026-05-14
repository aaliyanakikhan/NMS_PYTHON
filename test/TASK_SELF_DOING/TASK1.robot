*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Dynamic loading demo

*** Test Cases ***
Dynamic Loading Test
    Open Browser    https://the-internet.herokuapp.com/dynamic_loading/1    chrome
    Maximize Browser Window

    # Click the Start button to trigger loading
    Click Button    xpath=//div[@id='start']/button

    # Wait until the text "Hello World!" appears (max 15 seconds)
    Wait Until Page Contains    Hello World!    timeout=15s

    # Verify the text is present
    Page Should Contain    Hello World!

    # Capture screenshot for verification
    Capture Page Screenshot    dynamic_loading.png

    Close Browser
