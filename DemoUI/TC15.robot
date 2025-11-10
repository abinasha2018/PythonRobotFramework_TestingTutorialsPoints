*** Settings ***
Library    SeleniumLibrary
#Resource    ../Resource/resource.robot

*** Test Cases ***
TC15 - UserDefinedTest
    ${renValue}=        OpenBrowserKey      https://www.google.com/     Chrome
    Log To Console    ${renValue}
    Maximize Browser Window
    Input Text    name:q    testuser
    Sleep    2s
    Close Browser


