
*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***
WebTable
    Open Browser    https://testautomationpractice.blogspot.com/    chrome
    Maximize Browser Window
    Sleep    2s
    Scroll Element Into View    xpath://table[@name='BookTable']
    Sleep    2s
    ${row_count}=    Get Element Count    xpath://table[@name='BookTable']/tbody/tr
    Log To Console    Total number of rows: ${row_count}
    ${column_count}=    Get Element Count    xpath://table[@name='BookTable']/tbody/tr/td
    Log To Console   Total number of columns: ${column_count}
    ${Header_Count}=    Get Element Count    xpath://table[@name='BookTable']/tbody/tr[1]/th
    Log To Console   Total number of headers: ${Header_Count}
    ${OUTPUT}=         Get Text    xpath://table[@name='BookTable']/tbody/tr[4]/td[1]
    Log To Console    Book name in 4th row: ${OUTPUT}
    Table Cell Should Contain    xpath://table[@name='BookTable']    3    2    Mukesh
    Table Column Should Contain    xpath://table[@name='BookTable']    2   Amit
    Table Header Should Contain    xpath://table[@name='BookTable']    Author
    Table Row Should Contain    xpath://table[@name='BookTable']    6    Master In Java
    Close All Browsers
