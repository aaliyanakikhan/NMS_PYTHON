*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Iframe Handling Test
    Open Browser    https://the-internet.herokuapp.com/iframe    chrome
    Maximize Browser Window

    Wait Until Element Is Visible    xpath=//iframe[@id='mce_0_ifr']    5s

    Select Frame    xpath=//iframe[@id='mce_0_ifr']

    Execute Javascript    document.getElementById('tinymce').innerHTML='Hello from Robot Framework'
    Unselect Frame
    Capture Page Screenshot
    Sleep    3s
    [Teardown]    Close Browser