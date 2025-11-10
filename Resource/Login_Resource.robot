*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${BROWSER}    Chrome

*** Keywords ***
open my browsers
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    10 seconds

close my browsers
    Close All Browsers

InputText for user
    [Arguments]     ${userName}
    Input Text      name:username    ${userName}

InputText for Pwd
    [Arguments]     ${pwd}
    Input Password      name:password    ${pwd}

click login button
    Click Element       xpath://button[@type='submit']

Error message should be visible
    Page Should Contain     Invalid credentials

Title should be visible
    Page Should Contain   Employee List

Message should be visible
    ${textValue}=    Run Keyword And Return Status    Element Should Be Visible    xpath=//p[contains(text(),'Invalid credentials')]
    IF    ${textValue} == True
        Error message should be visible
    ELSE
        Title should be visible
    END





