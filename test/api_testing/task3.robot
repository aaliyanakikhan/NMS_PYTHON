*** Settings ***
Library     RequestsLibrary
Library     Collections
*** Test Cases ***
Create Todo
    Create Session  api      https://jsonplaceholder.typicode.com
    ${body}=    Create Dictionary    title=Learn Robot Framework    completed=${False}  userId=1
    ${response}=    POST On Session   api  /todos  json=${body}
    Should Be Equal As Integers  ${response.status_code}  201
    [Teardown]      Delete All Sessions