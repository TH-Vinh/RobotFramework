*** Settings ***
Library      DataDriver    file=../data/registration_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/LoginPage.robot
Resource     ../resources/pages/RegisterPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Register From CSV

*** Test Cases ***
Register Test Case

*** Keywords ***
Register From CSV
    [Arguments]    ${tc_id}    ${function}    ${title}    ${name}    ${email}    ${password}    ${expected}
    Log    Running ${tc_id} - ${title}

    IF    '${tc_id}' == 'TC03'
        Navigate To Login
        Verify Signup Section Visible
        Verify Login Page Loaded

    ELSE IF    '${tc_id}' == 'TC04'
        Navigate To Login
        ${new_email}=    Make Unique Email    tc04
        Register New User    ${name}    ${new_email}    ${password}
        Wait Until Page Contains    Logged in as    ${TIMEOUT}
        Press Keys    NONE    ESC
        Logout User
    ELSE IF    '${tc_id}' == 'TC05'
        Navigate To Login
        Start Signup    ${name}    ${email}
        Verify Existing Email Error

    ELSE IF    '${tc_id}' == 'TC06'
        Navigate To Login
        Input Text    ${REGISTER_EMAIL_INPUT}    ${email}
        Click Button    ${REGISTER_BTN}
        Element Should Be Visible    ${REGISTER_TITLE}

    ELSE IF    '${tc_id}' == 'TC07'
        Navigate To Login
        Input Text    ${REGISTER_NAME_INPUT}    ${name}
        Click Button    ${REGISTER_BTN}
        Element Should Be Visible    ${REGISTER_TITLE}

    ELSE IF    '${tc_id}' == 'TC08'
        Navigate To Login
        Input Text    ${REGISTER_NAME_INPUT}    ${name}
        Input Text    ${REGISTER_EMAIL_INPUT}    ${email}
        Click Button    ${REGISTER_BTN}
        Element Should Be Visible    ${REGISTER_TITLE}

    ELSE IF    '${tc_id}' == 'TC09'
        Navigate To Login
        ${new_email}=    Make Unique Email    tc09
        Start Signup And Wait Account Info    ${name}    ${new_email}
        Page Should Contain    Enter Account Information

    ELSE IF    '${tc_id}' == 'TC10'
        Navigate To Login
        ${new_email}=    Make Unique Email    tc10
        Register New User    ${name}    ${new_email}    ${password}
        Delete Account If Logged In
    END
