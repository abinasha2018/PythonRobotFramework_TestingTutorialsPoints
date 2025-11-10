
*** Settings ***
Library    SeleniumLibrary
Resource   ../Resource/Login_Resource.robot

Suite Setup       open my browsers
Suite Teardown    close my browsers

Test Template     FailedLogin

*** Test Cases ***        ${Username}       ${pwd}
valid user invalid pwd     Admin           admin
valid user valid pwd       Admin           admin123


*** Keywords ***
FailedLogin
    [Arguments]             ${Username}         ${pwd}
    Press Keys     name:username    CTRL+A    BACKSPACE
    InputText for user    ${Username}
    Press Keys     name:password    CTRL+A    BACKSPACE
    InputText for Pwd     ${pwd}
    click login button
    Sleep    2s
    Message should be visible
