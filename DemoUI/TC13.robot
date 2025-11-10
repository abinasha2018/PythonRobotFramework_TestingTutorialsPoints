
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://testautomationpractice.blogspot.com/
${BROWSER}    Chrome


*** Test Cases ***
Capture Test Screenshot
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    2s
    Input Text    id:name    Test User
    Sleep    1s
    Capture Element Screenshot  id:name    test_element_screenshot.png
    Sleep    1s
    Capture Page Screenshot    test_fullpage_screenshot.png
    Sleep    1s
    Close Browser
