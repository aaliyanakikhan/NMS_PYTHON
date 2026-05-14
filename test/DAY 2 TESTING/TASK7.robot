*** Settings ***
Library    SeleniumLibrary
*** Test Cases ***
Dropdown Handling Test
     Open Browser    https://the-internet.herokuapp.com/dropdown  chrome
     Maximize Browser Window
     Select From List By Label  id=dropdown  Option 2
     ${value}=  Get Selected List Label  id=dropdown
     Should Be Equal  ${value}   Option 2
     Select From List By Value   id=dropdown  1
     ${value2}=  Get Selected List Label  id=dropdown
     Should Be Equal  ${value2}    Option 1
     Capture Page Screenshot
     [Teardown]  Close Browser