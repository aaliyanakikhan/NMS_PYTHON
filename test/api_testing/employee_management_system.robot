*** Settings ***
Documentation    Employee Management System - CRUD tests using ReqRes API (with API key)
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://reqres.in
${API_KEY}     free_user_3DiBUreULzAUGjrTrN2TAEzn5Oa

*** Test Cases ***
Create Employee
    Create Session    api    ${BASE_URL}    headers={"Content-Type":"application/json","x-api-key":"${API_KEY}"}    verify=True
    ${body}=    Create Dictionary
    ...    name=John Employee
    ...    job=QA Engineer
    ${response}=    POST On Session    api    /api/users    json=${body}
    Log    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    201

Get Employee
    ${response}=    GET On Session    api    /api/users/2
    Log    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    200

Update Employee
    ${body}=    Create Dictionary
    ...    name=Updated Employee
    ...    job=Senior QA
    ${response}=    PUT On Session    api    /api/users/2    json=${body}
    Log    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    200

Delete Employee
    ${response}=    DELETE On Session    api    /api/users/2
    Log    ${response.text}
    Should Be Equal As Integers    ${response.status_code}    204
    [Teardown]    Delete All Sessions
