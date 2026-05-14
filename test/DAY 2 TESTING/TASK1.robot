*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers

*** Test Cases ***
Browser Navigation Demo
    Open Browser    https://example.com    chrome
    Maximize Browser Window
    Set Browser Implicit Wait    3s
    Go To    https://example.com/about
    Go Back
    Reload Page
    ${title}=    Get Title
    ${url}=      Get Location
    Log    Page title: ${title}
    Log    Current URL: ${url}
    Close Browser

Multiple Browsers Demo
    Open Browser    https://google.com    chrome    alias=browser1
    Open Browser    https://bing.com      firefox   alias=browser2
    Switch Browser  browser1
    Log    Switched back to Google browser
    Close All Browsers
