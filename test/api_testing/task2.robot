*** Settings ***
Documentation    Fetch /comments/5 and verify fields
Library    RequestsLibrary
Library    Collections

*** Test Cases ***
Get Single Comment
    Create Session    api    https://jsonplaceholder.typicode.com    verify=True
    ${response}=    GET On Session    api    /comments/5
    Should Be Equal As Integers    ${response.status_code}    200
    ${json}=    Set Variable    ${response.json()}
    ${email}=    Get From Dictionary    ${json}    email
    ${postId}=    Get From Dictionary    ${json}    postId
    Should Not Be Empty    ${email}
    Should Be Equal As Integers    ${postId}    1
    [Teardown]    Delete All Sessions
