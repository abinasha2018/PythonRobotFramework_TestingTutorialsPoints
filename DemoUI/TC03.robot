*** Settings ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://demo.automationtesting.in/Register.html
${browserName}    chrome

*** Test Cases  ***
TC03Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Sleep    2s
    Select Radio Button    radiooptions    Male
    Sleep    2s
    Select Checkbox    id:checkbox1
    Select Checkbox    id:checkbox3
    Sleep    2s
    Unselect Checkbox    id:checkbox1
    Sleep    2s
    Close Browser


*** Keywords  ***





