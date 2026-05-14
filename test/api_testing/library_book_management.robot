*** Settings ***
Documentation    CRUD tests for Book resource using JSONPlaceholder
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Add Book
    Create Session    api    ${BASE_URL}    verify=True
    ${body}=    Create Dictionary
    ...    title=Robot Framework Guide
    ...    body=Automation Testing Book
    ...    userId=1
    ${response}=    POST On Session    api    /posts    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201

Fetch Book
    ${response}=    GET On Session    api    /posts/1
    Should Be Equal As Integers    ${response.status_code}    200

Update Book
    ${body}=    Create Dictionary    title=Updated Robot Framework Guide
    ${response}=    PUT On Session    api    /posts/1    json=${body}
    Should Be Equal As Integers    ${response.status_code}    200

Delete Book
    ${response}=    DELETE On Session    api    /posts/1
    Should Be Equal As Integers    ${response.status_code}    200
    [Teardown]    Delete All Sessions
