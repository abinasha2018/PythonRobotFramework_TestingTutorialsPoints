
*** Settings  ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://www.google.com/
${browserName}    chrome

*** Test Cases  ***
TC08Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window

    Sleep   2s
    Open Browser    https://demo.automationtesting.in/Register.html    ${browserName}
    Maximize Browser Window
    Sleep   2s



#    Close Browser
    Close All Browsers


*** Keywords  ***