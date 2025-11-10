
*** Settings ***
Library    SeleniumLibrary
Resource    ../Keywords/login_key.robot

*** Variables ***
${URL}        https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    chrome
${USERNAME}   Admin
${PASSWORD}   admin123


*** Test Cases ***
LoginHRMS
    OpenMyBrowser    ${URL}    ${BROWSER}
    EnterName    ${USERNAME}
    EnterPassword    ${PASSWORD}
    ClickLogin
    sleep    3s
    Close Browser