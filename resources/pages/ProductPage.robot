*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${SEARCH_INPUT}          id:search_product
${SEARCH_BUTTON}         id:submit_search

${VIEW_PRODUCT_BTN}      xpath:(//a[contains(text(),'View Product')])[1]
${SECOND_PRODUCT_BTN}    xpath:(//a[contains(text(),'View Product')])[2]

${ADD_TO_CART_BTN}       xpath:(//a[contains(text(),'Add to cart')])[1]
${CONTINUE_SHOPPING}     xpath://button[contains(text(),'Continue Shopping')]
${VIEW_CART_MODAL}       xpath://u[contains(text(),'View Cart')]

*** Keywords ***
Search Product
    [Arguments]    ${search}
    Wait Until Element Is Visible    ${SEARCH_INPUT}    ${TIMEOUT}
    Input Text    ${SEARCH_INPUT}    ${search}
    Click Button    ${SEARCH_BUTTON}
    Wait Until Page Contains    Searched Products    ${TIMEOUT}

View First Product Detail
    Wait Until Element Is Visible    ${VIEW_PRODUCT_BTN}    ${TIMEOUT}
    Scroll Element Into View    ${VIEW_PRODUCT_BTN}
    Execute Javascript    document.querySelectorAll("a[href*='product_details']")[0].click()
    Wait Until Page Contains    Write Your Review    ${TIMEOUT}

View Second Product Detail
    Wait Until Element Is Visible    ${SECOND_PRODUCT_BTN}    ${TIMEOUT}
    Scroll Element Into View    ${SECOND_PRODUCT_BTN}
    Execute Javascript    document.querySelectorAll("a[href*='product_details']")[1].click()
    Wait Until Page Contains    Write Your Review    ${TIMEOUT}

Add First Product To Cart
    Wait Until Element Is Visible    ${ADD_TO_CART_BTN}    ${TIMEOUT}
    Scroll Element Into View    ${ADD_TO_CART_BTN}
    Execute Javascript    document.querySelectorAll("a[data-product-id]")[0].click()
    Sleep    2s
    Remove Ads

Verify Product Added To Cart
    Wait Until Page Contains    Added!    ${TIMEOUT}
    Wait Until Element Is Visible    ${CONTINUE_SHOPPING}    ${TIMEOUT}
    Click Element    ${CONTINUE_SHOPPING}

Add First Product And View Cart
    Wait Until Element Is Visible    ${ADD_TO_CART_BTN}    ${TIMEOUT}
    Scroll Element Into View    ${ADD_TO_CART_BTN}
    Execute Javascript    document.querySelectorAll("a[data-product-id]")[0].click()
    Sleep    2s
    Go To    https://automationexercise.com/view_cart
    Remove Ads
    Wait Until Page Contains    Shopping Cart    ${TIMEOUT}

Set Quantity And Add From Detail
    [Arguments]    ${quantity}
    View First Product Detail
    Clear Element Text    id:quantity
    Input Text    id:quantity    ${quantity}
    Execute Javascript    document.querySelector("button.cart").click()
    Wait Until Element Is Visible    ${VIEW_CART_MODAL}    ${TIMEOUT}
    Click Element    ${VIEW_CART_MODAL}