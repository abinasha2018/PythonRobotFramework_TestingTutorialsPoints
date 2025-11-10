
*** Settings ***
Library           SeleniumLibrary

*** Test Cases ***
ScrollingTest
    Open Browser    https://testautomationpractice.blogspot.com/    Chrome
    Maximize Browser Window
    Sleep    2s

#    Execute JavaScript    window.scrollBy(0, 1000);
#    Scroll Element Into View    xpath=//*[@id="HTML1"]/h2
    Execute JavaScript    window.scrollTo(0, document.body.scrollHeight);
    Sleep    2s
    Execute JavaScript    window.scrollTo(0, 0);
    Sleep    2s
    Close Browser





