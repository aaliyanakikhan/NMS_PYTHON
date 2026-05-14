*** Settings ***
Documentation    Fetch posts and validate fields
Library    RequestsLibrary
Library    Collections

*** Keywords ***
Fetch And Validate Post
    [Arguments]    ${id}
    ${response}=    GET On Session    api    /posts/${id}
    Should Be Equal As Integers    ${response.status_code}    200
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    id
    Dictionary Should Contain Key    ${json}    title
    Dictionary Should Contain Key    ${json}    body
    Dictionary Should Contain Key    ${json}    userId

*** Test Cases ***
Validate Post 1
    Create Session    api    https://jsonplaceholder.typicode.com    verify=True
    Fetch And Validate Post    1

Validate Post 2
    Fetch And Validate Post    2

Validate Post 3
    Fetch And Validate Post    3
    [Teardown]    Delete All Sessions
