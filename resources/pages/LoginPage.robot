*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${LOGIN_TITLE}             xpath://h2[text()='Login to your account']
${EMAIL_INPUT}             xpath://input[@data-qa='login-email']
${PASSWORD_INPUT}          xpath://input[@data-qa='login-password']
${LOGIN_BTN}               xpath://button[@data-qa='login-button']
${ERROR_MSG_LOGIN}         xpath://form[@action='/login']//p
${SIGNUP_TITLE}            xpath://h2[text()='New User Signup!']
${LOGOUT_BTN}              xpath://a[@href='/logout']

*** Keywords ***
Verify Login Page Loaded
    Wait Until Element Is Visible    ${LOGIN_TITLE}    ${TIMEOUT}

Verify Signup Section Visible
    Wait Until Element Is Visible    ${SIGNUP_TITLE}    ${TIMEOUT}

Login With Credentials
    [Arguments]    ${email}    ${password}
    Remove Ads
    Wait Until Element Is Visible    ${EMAIL_INPUT}    ${TIMEOUT}
    Input Text    ${EMAIL_INPUT}    ${email}
    Input Password    ${PASSWORD_INPUT}    ${password}
    Click Button    ${LOGIN_BTN}

Verify Login Success
    Wait Until Page Contains    Logged in as    ${TIMEOUT}

Verify Login Failed
    [Arguments]    ${expected}
    Wait Until Element Is Visible    ${ERROR_MSG_LOGIN}    ${TIMEOUT}
    Element Should Contain    ${ERROR_MSG_LOGIN}    incorrect

Logout User
    Go To    https://automationexercise.com/logout
    Sleep    1s
    Wait Until Page Contains    Login to your account    ${TIMEOUT}