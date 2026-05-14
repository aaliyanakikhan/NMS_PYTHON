*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Suite Teardown    Close All Browsers
Documentation    File upload demo

*** Variables ***
${FILE_PATH}    C:/Users/Admin/Desktop/sample.txt

*** Test Cases ***
File Upload Test
    File Should Exist    ${FILE_PATH}
    Open Browser    https://the-internet.herokuapp.com/upload    chrome
    Maximize Browser Window
    Choose File    id=file-upload    ${FILE_PATH}
    Click Button    id=file-submit
    Page Should Contain    File Uploaded!
    Capture Page Screenshot    file_upload.png
    Close Browser
