*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
Checkbox Validation Test
    Open Browser    https://the-internet.herokuapp.com/checkboxes    chrome
    Maximize Browser Window
    Checkbox Should Not Be Selected    xpath=(//input[@type='checkbox'])[1]
    Select Checkbox    xpath=(//input[@type='checkbox'])[1]
    Checkbox Should Be Selected    xpath=(//*[@id="checkboxes"]/input[1])
    #Checkbox Should Be Selected    xpath=(//input[@type='checkbox'])[1]
    Checkbox Should Be Selected    xpath=(//input[@type='checkbox'])[2]
    Unselect Checkbox    xpath=(//input[@type='checkbox'])[2]
    Checkbox Should Not Be Selected    xpath=(//input[@type='checkbox'])[2]
    Capture Page Screenshot
    [Teardown]    Close Browser