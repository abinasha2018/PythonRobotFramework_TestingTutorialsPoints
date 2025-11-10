
*** Settings  ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://demo.automationtesting.in/Register.html
${browserName}    chrome

*** Test Cases  ***
TC04Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Set Selenium Implicit Wait    10 seconds
    Select From List By Label    id:Skills    Adobe InDesign

    Select From List By Value    id:Skills    Android

    Select From List By Index    id:Skills    1

    Close Browser


*** Keywords  ***