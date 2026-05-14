*** Settings ***
Documentation    CRUD tests for FakeStore API
Library    RequestsLibrary
Library    Collections

*** Variables ***
${BASE_URL}    https://fakestoreapi.com

*** Test Cases ***
Create Product
    Create Session    api    ${BASE_URL}    verify=True
    ${body}=    Create Dictionary
    ...    title=Robot Laptop
    ...    price=1200
    ...    description=Gaming Laptop
    ...    category=electronics
    ${response}=    POST On Session    api    /products    json=${body}
    Should Be Equal As Integers    ${response.status_code}    201

Get Product
    ${response}=    GET On Session    api    /products/1
    Should Be Equal As Integers    ${response.status_code}    200

Update Product
    ${body}=    Create Dictionary    title=Updated Laptop    price=999
    ${response}=    PUT On Session    api    /products/1    json=${body}
    Should Be Equal As Integers    ${response.status_code}    200

Delete Product
    ${response}=    DELETE On Session    api    /products/1
    Should Be Equal As Integers    ${response.status_code}    200
    [Teardown]    Delete All Sessions
