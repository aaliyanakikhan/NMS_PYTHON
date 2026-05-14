*** Settings ***
Library    SeleniumLibrary
Documentation    Automate a search operation (Like a user searching in DuckDuckGo).

*** Variables ***
${BROWSER}    Chrome

*** Test Cases ***
Search in DuckDuckGo
    Open Browser    https://duckduckgo.com    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=searchbox_input    10s
    Input Text    id=searchbox_input    python panda tutorial
    Press Keys    id=searchbox_input    ENTER
    Wait Until Page Contains    Panda    10s
    Close Browser
