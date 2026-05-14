*** Settings ***
Documentation    API test to GET all todos and verify response
Library    RequestsLibrary
Library    Collections

*** Test Cases ***
GET All Todos
    Create Session    api    https://jsonplaceholder.typicode.com    verify=True
    ${response}=    GET On Session    api    /todos
    Should Be Equal As Integers    ${response.status_code}    200
    ${json}=    Set Variable    ${response.json()}
    Length Should Be    ${json}    200
    [Teardown]    Delete All Sessions
