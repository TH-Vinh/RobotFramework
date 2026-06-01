*** Settings ***
Library      DataDriver    file=../data/checkout_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/LoginPage.robot
Resource     ../resources/pages/ProductPage.robot
Resource     ../resources/pages/CartPage.robot
Resource     ../resources/pages/CheckoutPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Checkout From CSV

*** Test Cases ***
Checkout Test Case

*** Keywords ***
Run Checkout From CSV
    [Arguments]    ${id}    ${email}    ${password}    ${expected}
    Log    Running ${id}

    IF    '${id}' == 'TC35'
        Add Product Then Open Checkout Without Login
        Verify Checkout Login Modal Displayed

    ELSE IF    '${id}' == 'TC36'
        Navigate To Login
        Login With Credentials    ${email}    ${password}
        Add Product Then Open Checkout
        Verify Address Details Displayed

    ELSE IF    '${id}' == 'TC37'
        Navigate To Cart
        Page Should Contain    Cart is empty

    ELSE IF    '${id}' == 'TC38'
        Add Product Then Open Checkout
        Verify Address Details Displayed

    ELSE IF    '${id}' == 'TC39'
        Add Product Then Open Checkout
        Verify Order Summary Displayed

    ELSE IF    '${id}' == 'TC40'
        Complete Checkout

    ELSE IF    '${id}' == 'TC41'
        Checkout Empty Card Name
        Verify Order Is Not Placed

    ELSE IF    '${id}' == 'TC42'
        Checkout Empty Card Number
        Verify Order Is Not Placed

    ELSE IF    '${id}' == 'TC43'
        Checkout Empty CVC
        Verify Order Is Not Placed

    ELSE IF    '${id}' == 'TC44'
        Checkout Empty Expiry Month
        Verify Order Is Not Placed
        
    ELSE IF    '${id}' == 'TC45'
        Checkout Expired Card
        Verify Order Is Not Placed
    END