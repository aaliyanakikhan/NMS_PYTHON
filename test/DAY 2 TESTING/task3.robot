*** Settings ***
Library    SeleniumLibrary
Suite Teardown    Close All Browsers
Documentation    Login tests using SeleniumLibrary

*** Test Cases ***
Successful Login Test
    Open Browser    https://the-internet.herokuapp.com/login    chrome
    Maximize Browser Window
    Input Text    id=username    tomsmith
    Input Password    id=password    SuperSecretPassword!
    Click Button    Login
    Page Should Contain    You logged into a secure area!
    Capture Page Screenshot    successful_login.png
    Close Browser

Unsuccessful Login Test
    Open Browser    https://the-internet.herokuapp.com/login    chrome
    Maximize Browser Window
    Input Text    id=username    wronguser
    Input Password    id=password    wrongpassword
    Click Button    Login
    Page Should Contain    Your username is invalid!
    Capture Page Screenshot    unsuccessful_login.png
    Close Browser
