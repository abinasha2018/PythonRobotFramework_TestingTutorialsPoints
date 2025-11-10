
*** Test Cases ***
ForLoopTest
#    @{items}=    Create List    Apple    Banana    Cherry
    @{items}=    Create List    1   2   3   4   5
    FOR    ${COUNTER}    IN     @{items}
        Exit For Loop If    ${COUNTER} == 3

        Log To Console  ${COUNTER}
    END




