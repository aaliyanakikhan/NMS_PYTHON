*** Settings ***
Documentation    CRUD tests for Student resource using JSONPlaceholder
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Create Student
    Create Session    api    ${BASE_URL}    verify=True
    ${body}=    Create Dictionary
    ...    title=Student Record
    ...    completed=${False}
    ...    userId=1
    ${response}=    POST On Session    api    /todos    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201

Get Student
    ${response}=    GET On Session    api    /todos/1
    Should Be Equal As Integers    ${response.status_code}    200

Update Student
    ${body}=    Create Dictionary
    ...    title=Updated Student Record
    ...    completed=${True}
    ${response}=    PUT On Session    api    /todos/1    json=${body}
    Should Be Equal As Integers    ${response.status_code}    200

Delete Student
    ${response}=    DELETE On Session    api    /todos/1
    Should Be Equal As Integers    ${response.status_code}    200
    [Teardown]    Delete All Sessions
