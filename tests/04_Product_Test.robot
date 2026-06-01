*** Settings ***
Library      DataDriver    file=../data/product_data.csv    dialect=excel    encoding=utf_8_sig
Resource     ../resources/common.robot
Resource     ../resources/pages/ProductPage.robot

Suite Setup       Open AutomationExercise Website
Suite Teardown    Close AutomationExercise Website
Test Setup        Go Home
Test Template     Run Product From CSV

*** Test Cases ***
Product Test Case

*** Keywords ***
Run Product From CSV
    [Arguments]    ${id}    ${search}
    Log    Running ${id}

    IF    '${id}' == 'TC19'
        Navigate To Products
        Page Should Contain    All Products

    ELSE IF    '${id}' == 'TC20'
        Navigate To Products
        View First Product Detail
        Page Should Contain    Write Your Review

    ELSE IF    '${id}' == 'TC21'
        Navigate To Products
        Search Product    ${search}
        Page Should Contain    Searched Products
        Page Should Contain    Blue Top

    ELSE IF    '${id}' == 'TC22'
        Navigate To Products
        Search Product    ${search}
        Page Should Contain    Searched Products

    ELSE IF    '${id}' == 'TC23'
        Navigate To Products
        Add First Product To Cart
        Verify Product Added To Cart

    ELSE IF    '${id}' == 'TC24'
        Navigate To Products
        View First Product Detail
        Page Should Contain    Category
        Page Should Contain    Availability
        Page Should Contain    Condition
        Page Should Contain    Brand

    ELSE IF    '${id}' == 'TC25'
        Navigate To Products
        View First Product Detail
        Go Back
        Navigate To Products
        View Second Product Detail
        Page Should Contain    Write Your Review

    ELSE IF    '${id}' == 'TC26'
        Navigate To Products
        Search Product    ${search}
        Page Should Contain    Searched Products
    END