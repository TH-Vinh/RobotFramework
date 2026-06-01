*** Settings ***
Library      DataDriver    file=../data/home_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Home From CSV

*** Test Cases ***
Home Test Case

*** Keywords ***
Run Home From CSV
    [Arguments]    ${id}    ${title}    ${expected}
    Log    Running ${id} - ${title}

    IF    '${id}' == 'TC01'
        Go Home
        Page Should Contain    ${expected}

    ELSE IF    '${id}' == 'TC02'
        Go Home
        Page Should Contain Element    ${NAV_PRODUCTS}
        Page Should Contain Element    ${NAV_CART}
        Page Should Contain Element    ${NAV_LOGIN}
    END