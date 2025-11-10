*** Settings ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://demo.automationtesting.in/Register.html
${browserName}    chrome

*** Test Cases  ***
TC04Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Sleep    2s
    Select From List By Label    id:Skills    Adobe InDesign
    Sleep    2s
    Select From List By Value    id:Skills    Android
    sleep    2s
    Select From List By Index    id:Skills    1
    Sleep    2s
    Close Browser


*** Keywords  ***





