*** Settings ***
Library         RequestsLibrary
Library         Collections
*** Test Cases ***
Complete CRUD Flow
    Create Session  api     https://jsonplaceholder.typicode.com

    ${body}=     Create Dictionary  title=Robot Test    body=API Testing    userId=1
    ${post_resp}=   POST On Session     api     /posts  json=${body}
    Should Be Equal As Integers     ${post_resp.status_code}  201

    ${update}=      Create Dictionary     id=1   title=Updated Title     body=Updated Body  userId=1
    ${put_resp}=     PUT On Session      api     /posts/1    json=${update}
    Should Be Equal As Integers  ${put_resp.status_code}     200

    ${del_resp}=    DELETE On Session   api     /posts/1
    Should Be Equal As Integers     ${del_resp.status_code}  200
    [Teardown]    Delete All Sessions