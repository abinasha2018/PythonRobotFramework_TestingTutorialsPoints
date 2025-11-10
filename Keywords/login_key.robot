
*** Settings ***
Library    SeleniumLibrary
Variables  ../Objects/Login_object.py

*** Keywords ***
OpenMyBrowser
    [Arguments]    ${url}       ${Browser}
    Open Browser    ${url}    ${Browser}
    Maximize Browser Window
    sleep    2s


EnterName
    [Arguments]    ${username}
    Input Text    ${txt_name}    ${username}


EnterPassword
    [Arguments]    ${password}
    Input Text    ${txt_password}    ${password}


ClickLogin
    Click Element    ${btn_login}
    sleep    2s


