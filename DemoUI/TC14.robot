
*** Settings ***
Library           SeleniumLibrary


*** Test Cases ***
TC14 -Mouse Operations
    Open Browser    https://testautomationpractice.blogspot.com/    chrome
    Maximize Browser Window
    Sleep    2s
#    Double Click Element    xpath=//button[@ondblclick='myFunction1()']
#    Sleep    4s
#    Open Context Menu    xpath=//button[@ondblclick='myFunction1()']
    Go To    https://www.globalsqa.com/demo-site/draganddrop/#Accepted%20Elements
    Sleep    2s
    Select Frame    xpath:(//iframe[@class='demo-frame'])[1]
    Sleep    2s
    Drag And Drop    xpath://h5[text()='High Tatras 2']    xpath://div[@id='trash']
    Sleep    2s
    Close All Browsers












