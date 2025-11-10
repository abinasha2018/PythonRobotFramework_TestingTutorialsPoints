
*** Settings ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://www.google.com/
${browserName}    chrome

*** Test Cases  ***
TC06Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --incognito
    Create WebDriver    Chrome    options=${options}
    Sleep    2s
    Close Browser


*** Keywords  ***





