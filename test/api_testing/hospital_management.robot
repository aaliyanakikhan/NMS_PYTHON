*** Settings ***
Documentation    CRUD tests for Patient resource using JSONPlaceholder
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Create Patient
    Create Session    api    ${BASE_URL}    verify=True
    ${body}=    Create Dictionary
    ...    name=John Patient
    ...    email=john@hospital.com
    ${response}=    POST On Session    api    /users    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201

Get Patient
    ${response}=    GET On Session    api    /users/1
    Should Be Equal As Integers    ${response.status_code}    200

Update Patient
    ${body}=    Create Dictionary    name=Updated Patient
    ${response}=    PUT On Session    api    /users/1    json=${body}
    Should Be Equal As Integers    ${response.status_code}    200

Delete Patient
    ${response}=    DELETE On Session    api    /users/1
    Should Be Equal As Integers    ${response.status_code}    200
    [Teardown]    Delete All Sessions
