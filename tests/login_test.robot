*** Settings ***

Resource    ../resources/keywords.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser Session


*** Test Cases ***

Verify Successful Login

    Login    ${USERNAME}    ${PASSWORD}

    Verify Login

    Logout