*** Settings ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://www.google.com/
${browserName}    chrome

*** Test Cases  ***
TC02Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Sleep    2s
    ${nameField}=    Set Variable    name:q
    Element Should Be Visible    ${nameField}
    Element Should Be Enabled    ${nameField}
    Input Text    ${nameField}    Abinasha
    Sleep    2s
    Clear Element Text    ${nameField}
    Sleep    5s
    Close Browser


*** Keywords  ***





