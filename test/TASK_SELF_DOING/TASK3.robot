*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    JavaScript alert handling demo

*** Test Cases ***
Alert Handling Test
    Open Browser    https://the-internet.herokuapp.com/javascript_alerts    chrome
    Maximize Browser Window

    # Click the button to trigger the JS alert
    Click Button    xpath=//button[text()='Click for JS Alert']

    # Handle the alert (accepts it by default)
    Handle Alert

    # Verify the result message on the page
    Page Should Contain    You successfully clicked an alert

    # Capture screenshot for verification
    Capture Page Screenshot    alert_test.png

    Close Browser
