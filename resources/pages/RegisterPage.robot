*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${REGISTER_TITLE}          xpath://h2[contains(text(), 'New User Signup')]
${REGISTER_NAME_INPUT}     xpath://input[@data-qa='signup-name']
${REGISTER_EMAIL_INPUT}    xpath://input[@data-qa='signup-email']
${REGISTER_BTN}            xpath://button[@data-qa='signup-button']
${REGISTER_ERROR}          xpath://form[@action='/signup']//p

${ACCOUNT_INFO_TITLE}      xpath://b[contains(text(), 'Enter Account Information')]
${ACCOUNT_TITLE_MRS}       id:id_gender2
${ACCOUNT_TITLE_MR}        id:id_gender1
${ACCOUNT_PASSWORD}        id:password
${ACCOUNT_DAY}             id:days
${ACCOUNT_MONTH}           id:months
${ACCOUNT_YEAR}            id:years
${ACCOUNT_NEWSLETTER}      id:newsletter
${ACCOUNT_OPTIN}           id:optin

${ACCOUNT_FIRST_NAME}      id:first_name
${ACCOUNT_LAST_NAME}       id:last_name
${ACCOUNT_COMPANY}         id:company
${ACCOUNT_ADDRESS}         id:address1
${ACCOUNT_ADDRESS2}        id:address2
${ACCOUNT_COUNTRY}         id:country
${ACCOUNT_STATE}           id:state
${ACCOUNT_CITY}            id:city
${ACCOUNT_ZIPCODE}         id:zipcode
${ACCOUNT_MOBILE}          id:mobile_number

${ACCOUNT_CREATE_BTN}      xpath://button[@data-qa='create-account']
${ACCOUNT_CREATED}         xpath://b[contains(text(), 'Account Created')]
${CONTINUE_BTN}            xpath://a[@data-qa='continue-button']
${DELETE_ACCOUNT_BTN}      xpath://a[@href='/delete_account']
${ACCOUNT_DELETED}         xpath://b[contains(text(), 'Account Deleted')]

*** Keywords ***
Start Signup
    [Arguments]    ${name}    ${email}
    Input Text    ${REGISTER_NAME_INPUT}    ${name}
    Input Text    ${REGISTER_EMAIL_INPUT}    ${email}
    Scroll Element Into View    ${REGISTER_BTN}
    Sleep    1s
    Execute Javascript    document.querySelector("[data-qa='signup-button']").click()

Start Signup And Wait Account Info
    [Arguments]    ${name}    ${email}
    Start Signup    ${name}    ${email}
    Wait Until Element Is Visible    ${ACCOUNT_INFO_TITLE}    ${TIMEOUT}

Verify Existing Email Error
    Wait Until Element Is Visible    ${REGISTER_ERROR}    ${TIMEOUT}
    Element Should Contain    ${REGISTER_ERROR}    Email Address already exist!

Fill Account Information
    [Arguments]    ${title}=Mrs    ${password}=Password123    ${day}=10    ${month}=May    ${year}=2004
    Run Keyword If    '${title}'=='Mrs'    Click Element    ${ACCOUNT_TITLE_MRS}
    Run Keyword If    '${title}'=='Mr'     Click Element    ${ACCOUNT_TITLE_MR}
    Input Password    ${ACCOUNT_PASSWORD}    ${password}
    Select From List By Value    ${ACCOUNT_DAY}    ${day}
    Select From List By Label    ${ACCOUNT_MONTH}    ${month}
    Select From List By Value    ${ACCOUNT_YEAR}    ${year}

Fill Address Information
    Input Text    ${ACCOUNT_FIRST_NAME}    Nguyen
    Input Text    ${ACCOUNT_LAST_NAME}     A
    Input Text    ${ACCOUNT_COMPANY}       QNU
    Input Text    ${ACCOUNT_ADDRESS}       123 Main Street
    Input Text    ${ACCOUNT_ADDRESS2}      Apt 01
    Select From List By Label    ${ACCOUNT_COUNTRY}    United States
    Input Text    ${ACCOUNT_STATE}         Utah
    Input Text    ${ACCOUNT_CITY}          Los Angeles
    Input Text    ${ACCOUNT_ZIPCODE}       90001
    Input Text    ${ACCOUNT_MOBILE}        0987654321

Create Account
    Scroll Element Into View    ${ACCOUNT_CREATE_BTN}
    Execute Javascript  document.querySelector("[data-qa='create-account']").click()
    Wait Until Element Is Visible    ${ACCOUNT_CREATED}    ${TIMEOUT}
    Execute Javascript  document.querySelector("[data-qa='continue-button']").click()
    Wait Until Page Contains    Logged in as    ${TIMEOUT}

Register New User
    [Arguments]    ${name}    ${email}    ${password}=Password123
    Start Signup And Wait Account Info    ${name}    ${email}
    Fill Account Information    Mrs    ${password}    12    May    2004
    Fill Address Information
    Create Account

Delete Account If Logged In
    Press Keys    NONE    ESC
    Go To    https://automationexercise.com/delete_account
    Wait Until Element Is Visible    ${ACCOUNT_DELETED}    ${TIMEOUT}
    Execute Javascript    document.querySelector("[data-qa='continue-button']").click()