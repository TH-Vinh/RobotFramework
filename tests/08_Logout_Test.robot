*** Settings ***
Library      DataDriver    file=../data/logout_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/LoginPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Logout From CSV

*** Test Cases ***
Logout Test Case

*** Keywords ***
Run Logout From CSV
    [Arguments]    ${id}    ${email}    ${password}    ${expected}

    Log    Running ${id}

    IF    '${id}' == 'TC49'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Success
        Logout User
        Page Should Contain    ${expected}

    ELSE IF    '${id}' == 'TC50'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Success
        Logout User
        Page Should Contain    ${expected}

    ELSE IF    '${id}' == 'TC51'
        Go To    https://automationexercise.com/logout
        Wait Until Page Contains    ${expected}    ${TIMEOUT}
    END