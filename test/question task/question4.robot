*Q4 Writeatestcase'CheckStringOperations'using:GetLength,ShouldBeEqual,ConvertToUpperCasekeywords.
*** Settings ***
Documentation    String operation checks using built-in keywords.
Library       String
*** Test Cases ***
CheckStringOperations
    ${text}=    Set Variable    hello
    ${length}=    Get Length    ${text}
    Should Be Equal As Integers    ${length}    5
    ${upper}=    Convert To Upper Case    ${text}
    Should Be Equal    ${upper}    HELLO
