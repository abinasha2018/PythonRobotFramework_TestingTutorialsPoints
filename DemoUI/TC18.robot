
*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
CountLinkPresentAndExtractText
    Open Browser    https://demo.guru99.com/test/newtours/    chrome
    Maximize Browser Window
    Sleep    2s
    ${Countlinks}=    Get Element Count    //a
    Log To Console    Total number of links present on the page: ${Countlinks}
    FOR    ${INDEX}    IN RANGE   1   ${Countlinks}+1
        ${link_text}=    Get Text    xpath:(//a)[${INDEX}]
        Log To Console    Link ${INDEX}: ${link_text}
    END
