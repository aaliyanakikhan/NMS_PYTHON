*** Settings ***
Documentation    My first Robot Framework test suite
Library          String
Library          Collections

*** Variables ***
${GREETING}      Hello
${NAME}          Aaliya

*** Test Cases ***
My First Test
    [Documentation]    This test verifies basic keyword usage
    Log    Hello, Robot Framework!
    ${result}=    Catenate    ${GREETING}    ${NAME}
    Should Be Equal    ${result}    Hello Aaliya
    Log    Result: ${result}
