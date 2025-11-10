*** Settings ***
Library    SeleniumLibrary

*** Variables  ***
${url}    https://demo.mobiscroll.com/fullscreen/select/multiple-select#
${browserName}    chrome

*** Test Cases  ***
TC04Test
    Open Browser    ${url}    ${browserName}
    Maximize Browser Window
    Sleep    2s
    Select From List By Label    id:multiple-select-select    Books
    Sleep    2s
    Select From List By Label    id:multiple-select-select    Electronics & Computers
    sleep    2s
    Unselect From List By Label    id:multiple-select-select   Books
    Sleep    2s
    Close Browser


*** Keywords  ***





