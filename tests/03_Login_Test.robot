*** Settings ***
Library      DataDriver    file=../data/login_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/LoginPage.robot

Test Setup       Open AutomationExercise Website
Test Teardown    Close AutomationExercise Website
Test Template    Run Login From CSV

*** Test Cases ***
Login Test Case

*** Keywords ***
Run Login From CSV
    [Arguments]    ${id}    ${email}    ${password}    ${expected}
    Log    Running ${id}

    IF    '${id}' == 'TC11'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Success

    ELSE IF    '${id}' == 'TC12'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Failed    ${expected}

    ELSE IF    '${id}' == 'TC13'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Failed    ${expected}

    ELSE IF    '${id}' == 'TC14'
        Navigate To Login
        Input Password    ${PASSWORD_INPUT}    ${password}
        Execute Javascript    document.querySelector("[data-qa='login-button']").click()
        Page Should Contain    Login to your account

    ELSE IF    '${id}' == 'TC15'
        Navigate To Login
        Input Text    ${EMAIL_INPUT}    ${email}
        Execute Javascript    document.querySelector("[data-qa='login-button']").click()
        Page Should Contain    Login to your account

    ELSE IF    '${id}' == 'TC16'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Verify Login Success
        Logout User

    ELSE IF    '${id}' == 'TC17'
        Navigate To Login
        Input Text    ${EMAIL_INPUT}    ${email}
        Input Password    ${PASSWORD_INPUT}    ${password}
        Execute Javascript    document.querySelector("[data-qa='login-button']").click()
        Page Should Contain    Login to your account

    ELSE IF    '${id}' == 'TC18'
        Navigate To Login
        Verify Login Page Loaded
    END