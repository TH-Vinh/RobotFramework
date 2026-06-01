*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${SUBSCRIPTION_EMAIL}  id:susbscribe_email
${SUBSCRIPTION_BTN}    id:subscribe
${SUBSCRIPTION_MSG}    xpath://div[contains(text(),'You have been successfully subscribed!')]

*** Keywords ***
Subscribe On Current Page
    [Arguments]    ${email}
    Scroll Element Into View    ${SUBSCRIPTION_EMAIL}
    Input Text    ${SUBSCRIPTION_EMAIL}    ${email}
    Click Button    ${SUBSCRIPTION_BTN}
    Wait Until Element Is Visible    ${SUBSCRIPTION_MSG}    ${TIMEOUT}
