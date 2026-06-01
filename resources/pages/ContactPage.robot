*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${CONTACT_NAME}      xpath://input[@data-qa='name']
${CONTACT_EMAIL}     xpath://input[@data-qa='email']
${CONTACT_SUBJECT}   xpath://input[@data-qa='subject']
${CONTACT_MESSAGE}   xpath://textarea[@data-qa='message']
${CONTACT_SUBMIT}    xpath://input[@data-qa='submit-button']

*** Keywords ***
Submit Contact Form
    [Arguments]    ${name}    ${email}    ${message}
    Wait Until Element Is Visible    ${CONTACT_NAME}    ${TIMEOUT}
    Input Text    ${CONTACT_NAME}       ${name}
    Input Text    ${CONTACT_EMAIL}      ${email}
    Input Text    ${CONTACT_SUBJECT}    Test Subject
    Input Text    ${CONTACT_MESSAGE}    ${message}
    Execute Javascript    document.querySelector("[data-qa='submit-button']").click()
    Handle Alert    ACCEPT