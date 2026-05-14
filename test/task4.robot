*** Variables ***
@{FRUIT}    Apple    Banana    Grapes    Papaya    PineApple

*** Test Cases ***
Test List
    Log    ${FRUIT}[0]    # Logs "Apple"
    Log    ${FRUIT}[4]    # Logs "PineApple"
    Should Be Equal    ${FRUIT}[0]    Apple
    ${len}=    Get Length    ${FRUIT}
    Should Be Equal As Integers    ${len}    5
