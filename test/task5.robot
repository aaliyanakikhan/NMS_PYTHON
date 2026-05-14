
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    edge

*** Test Cases ***
Search In Google
    Open Browser    https://www.google.com    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    name=q    10s
    Input Text    name=q    Spring boot tutorial
    Press Keys    name=q    ENTER
    Wait Until Page Contains    Spring
    Close Browser
