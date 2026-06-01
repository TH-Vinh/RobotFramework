*** Settings ***
Library      DataDriver    file=../data/cart_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/ProductPage.robot
Resource     ../resources/pages/CartPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Cart From CSV

*** Test Cases ***
Cart Test Case

*** Keywords ***
Run Cart From CSV
    [Arguments]    ${id}    ${quantity}
    Log    Running ${id}

    IF    '${id}' == 'TC27'
        Navigate To Products
        Add First Product And View Cart
        Verify Cart Has Product

    ELSE IF    '${id}' == 'TC28'
        Navigate To Products
        Add First Product To Cart
        Add First Product And View Cart
        Verify Cart Has Product

    ELSE IF    '${id}' == 'TC29'
        Navigate To Products
        Add First Product And View Cart
        Wait Until Element Is Visible    ${CART_PRICE}    ${TIMEOUT}

    ELSE IF    '${id}' == 'TC30'
        Navigate To Products
        Add First Product And View Cart
        Wait Until Element Is Visible    ${CART_QUANTITY}    ${TIMEOUT}

    ELSE IF    '${id}' == 'TC31'
        Navigate To Products
        Add First Product And View Cart
        Wait Until Element Is Visible    ${CART_TOTAL}    ${TIMEOUT}

    ELSE IF    '${id}' == 'TC32'
        Navigate To Products
        Add First Product And View Cart
        Remove Product From Cart

    ELSE IF    '${id}' == 'TC33'
        Navigate To Products
        Add First Product To Cart
        Page Should Contain    All Products

    ELSE IF    '${id}' == 'TC34'
        Navigate To Products
        Add First Product To Cart
        Navigate To Cart
        Page Should Contain    Shopping Cart
    END