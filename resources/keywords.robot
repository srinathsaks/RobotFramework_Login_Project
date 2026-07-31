*** Settings ***

Library    SeleniumLibrary

Resource   variables.robot


*** Keywords ***

Open Browser To Login Page

    Open Browser    ${URL}    ${BROWSER}

    Maximize Browser Window

    Set Selenium Timeout    10 seconds


Login

    [Arguments]    ${username}    ${password}

    Wait Until Element Is Visible    xpath=//input[@name='username']

    Input Text    xpath=//input[@name='username']    ${username}

    Input Password    xpath=//input[@name='password']    ${password}

    Click Button    xpath=//button[@type='submit']


Verify Login

    Wait Until Page Contains Element    xpath=//h2

    Element Should Be Visible    xpath=//h2


Logout

    Click Element    xpath=//button[contains(.,'Log out')]

    Wait Until Page Contains Element    xpath=//button[@type='submit']


Close Browser Session

    Close Browser