*** Settings ***
Library    SeleniumLibrary
*** Keywords ***
OpenBrowserKey
    [Arguments]     ${Url}    ${Browser}
    Open Browser    ${Url}    ${Browser}
    ${Title}        Get Title
    RETURN        ${Title}