*** Settings ***
Library    RequestsLibrary
Library    Collections
*** Test Cases ***
Put Operation
    Create Session    api    https://jsonplaceholder.typicode.com

    ${update}=    Create Dictionary    id=1    title=Updated Title    body=Updated Body    userId=1
    ${upt_resp}=    PUT On Session    api    /posts/1    json${update}
    Should Be Equal As Integers    ${upt_resp.status_code}    200

    [Teardown]    Delete All Sessions
