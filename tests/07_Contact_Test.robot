*** Settings ***
Library      DataDriver    file=../data/contact_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/ContactPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Contact From CSV

*** Test Cases ***
Contact Test Case

*** Keywords ***
Run Contact From CSV
    [Arguments]    ${id}    ${name}    ${email}    ${message}    ${expected}
    Log    Running ${id}

    IF    '${id}' == 'TC46'
        Navigate To Contact
        Page Should Contain    ${expected}

    ELSE IF    '${id}' == 'TC47'
        Navigate To Contact
        Submit Contact Form    ${name}    ${email}    ${message}
        Page Should Contain    ${expected}

    ELSE IF    '${id}' == 'TC48'
        Navigate To Contact
        Submit Contact Form    ${name}    ${email}    ${message}

        Element Should Not Be Visible
        ...     xpath://div[contains(@class,'status alert-success')]
    END