
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://demo.automationtesting.in/Windows.html
${BROWSER}    Chrome

*** Test Cases ***
TC11 Handle Tabbed and Multiple Window
    Open Browser  ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    2s

    Open Browser  https://www.google.com/    ${BROWSER}
    Maximize Browser Window
    Sleep    2s

    Switch Browser    1
    ${FirstTitle}=    Get Title
    Log To Console    ${FirstTitle}
#    Click Element    xpath=//a//button[@class='btn btn-info']
#    Sleep    4s
#    Switch Window    title=Selenium
#    Sleep    4s
#    Click Element    //a[text()='Register now!']
#    Sleep    2s
    Sleep    2s
    Switch Browser    2
    ${SecondTitle}=    Get Title
    Log To Console    ${SecondTitle}



    Close All Browsers



