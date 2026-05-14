**Q2 Adda***Variables***sectionwith${NUM1}=10,${NUM2}=20.Writeatestthatusesthesetoverifytheirsumis
30.
        *** Settings ***
Documentation    Calculator tests using built-in keywords.

*** Variables ***
${NUM1}    10
${NUM2}    20

*** Test Cases ***
Add Two Numbers From Variables
    ${result}=    Evaluate    ${NUM1} + ${NUM2}
    Should Be Equal As Integers    ${result}    30
