*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    edge

*** Test Cases ***
Search in Google
    Open Browser    https://www.google.com    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    xpath=//textarea[@name="q"]    10s
    Input Text    xpath=//textarea[@name="q"]    python panda tutorial
    Press Keys    xpath=//textarea[@name="q"]    ENTER
    Wait Until Page Contains    pandas    10s
    Close Browser
