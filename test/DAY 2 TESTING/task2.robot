*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers

*** Variables ***
${GOOGLE_URL}    https://www.google.com
${YOUTUBE_URL}   https://www.youtube.com

*** Test Cases ***
Forward Navigation Test
    Open Browser    ${GOOGLE_URL}    chrome
    Maximize Browser Window
    Set Browser Implicit Wait    3s

    Go To    ${YOUTUBE_URL}
    Sleep    5s

    Go Back
    Sleep    5s

    Execute Javascript    window.history.forward()
    Sleep    5s

    ${title}=    Get Title
    ${url}=      Get Location
    Log    Page title: ${title}
    Log    Current URL: ${url}

    Close Browser
