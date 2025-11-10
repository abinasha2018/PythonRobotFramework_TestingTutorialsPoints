
*** Settings ***

Suite Setup    Log To Console    Opening Browser
Suite Teardown    Log To Console    Closing Browser

Test Setup    Log To Console    Login Page
Test Teardown    Log To Console    Logout Page

*** Test Cases ***
Test Case 1
    Log To Console    Executing Test Case 1
Test Case 2
    Log To Console    Executing Test Case 2
Test Case 3
    Log To Console    Executing Test Case 3