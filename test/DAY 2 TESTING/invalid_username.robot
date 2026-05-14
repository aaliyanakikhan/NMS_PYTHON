*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Test invalid username login

*** Test Cases ***
Invalid Username Test
    Open Browser    https://the-internet.herokuapp.com/login    chrome
    Maximize Browser Window
    Input Text    id=username    wronguser
    Input Password    id=password    SuperSecretPassword!
    Click Button    Login
    Page Should Contain    Your username is invalid!
    Capture Page Screenshot    invalid_username.png
    Close Browser
