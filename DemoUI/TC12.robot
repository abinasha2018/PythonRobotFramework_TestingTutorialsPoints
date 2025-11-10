*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
TC12 - BrowserTestCase
    Open Browser    https://google.com/    chrome
    Maximize Browser Window
    Sleep    2s
    ${Location}=    Get Location
    Log To Console    ${Location}
    Sleep    2s
    Go To    https://www.bigcommerce.com/
    ${Location1}=    Get Location
    Log To Console    ${Location1}
    Sleep    2s
    Go Back
    ${Location2}=    Get Location
    Log To Console    ${Location2}
    Sleep    2s
    Close All Browsers
