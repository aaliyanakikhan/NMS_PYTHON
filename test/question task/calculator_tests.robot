**Createafile'calculator_tests.robot'.Writeatestcase'AddTwoNumbers'thatverifies2+3=5usingbuilt-in
keywords.
        *** Settings ***
Documentation    Basic calculator test using built-in keywords.

*** Test Cases ***
Add Two Numbers
    ${result}=    Evaluate    2 + 3
    Should Be Equal As Integers    ${result}    5
