*** Settings ***
Library    SeleniumLibrary
Documentation    Automate a search operation (like a user searching in DuckDuckGo).

*** Variables ***
${BROWSER}    chrome

*** Test Cases ***
Search In DuckDuckGo
    Open Browser    https://duckduckgo.com    ${BROWSER}
    Maximize Browser Window
    Input Text    name=q    Spring boot tutorial
    Press Keys    name=q    ENTER
    Wait Until Page Contains    Spring
    Close Browser
