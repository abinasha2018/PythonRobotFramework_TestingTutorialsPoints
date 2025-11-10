
*** Settings ***
Library           SeleniumLibrary

*** Variables ***
${URL}            https://testautomationpractice.blogspot.com/
${BROWSER}        Firefox

*** Test Cases ***
TC09 Handle Alerts
    Open Browser  ${URL}  ${BROWSER}
    Maximize Browser Window
    Sleep  2s
    Click Button  id:confirmBtn
    Sleep  2s
    Handle Alert  ACCEPT
    Sleep  2s
    Click Button  id:confirmBtn
    Sleep  2s
    Handle Alert  DISMISS
    Sleep  2s
    Click Button  id:confirmBtn
    Sleep  2s
    Handle Alert  Leave
#    Alert Should Be Present  Press a button!
    Sleep  2s
    Close Browser


*** Keywords ***
# No custom keywords needed for this test case







