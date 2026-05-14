*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Test invalid password login

*** Test Cases ***
Invalid Password Test
    Open Browser    https://the-internet.herokuapp.com/login    chrome
    Maximize Browser Window
    Input Text    id=username    tomsmith
    Input Password    id=password    wrongpassword
    Click Button    Login
    Page Should Contain    Your password is invalid!
    Capture Page Screenshot    invalid_password.png
    Close Browser
