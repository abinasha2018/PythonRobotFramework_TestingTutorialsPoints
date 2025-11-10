
*** Settings ***
Library    SeleniumLibrary


*** Variables ***
${URL}    https://ui.vision/demo/webtest/frames/
${BROWSER}    Chrome

*** Test Cases ***
Test Frames Interaction Tc10
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    2s
    # Switch to frame 1
    Select Frame    xpath://frame[@src='frame_1.html']
    Sleep    1s
    # Verify text in frame 1
    Input Text      name:mytext1    Frame 1 Text
    Sleep    1s
    Unselect Frame
    Sleep    1s
    # Switch to frame 2
    Select Frame    xpath://frame[@src='frame_2.html']
    Sleep    1s
    # Verify text in frame 2
    Input Text      name:mytext2    Frame 2 Text
    Sleep    1s
    Unselect Frame
    Sleep    1s

    #Verify link in  frame5
    Select Frame    xpath://frame[@src='frame_5.html']
    Sleep    1s
    CLick Link    xpath://*[@href]
    Sleep    2s
    Unselect Frame
    Sleep    1s

    Close Browser