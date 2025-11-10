
*** Settings  ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://www.google.com/
${browserName}    headlesschrome

*** Test Cases  ***
TC01Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Sleep    2s

    enterValuesField

    Sleep    5s
    Close Browser


*** Keywords  ***
enterValuesField
    Input Text    name:q    Abinasha
    Sleep    2s
    Click Button    name:btnK




