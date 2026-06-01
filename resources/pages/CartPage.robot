*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot

*** Variables ***
${CART_PRODUCT}        xpath://tr[contains(@id,'product')]
${DELETE_CART_BTN}     xpath://a[contains(@class,'cart_quantity_delete')]
${PROCEED_CHECKOUT}    xpath://a[contains(text(),'Proceed To Checkout')]
${CART_PRICE}          xpath:(//td[contains(@class,'cart_price')])[1]
${CART_QUANTITY}       xpath:(//td[contains(@class,'cart_quantity')])[1]
${CART_TOTAL}          xpath:(//td[contains(@class,'cart_total')])[1]

*** Keywords ***
Verify Cart Has Product
    Wait Until Element Is Visible    ${CART_PRODUCT}    ${TIMEOUT}

Remove Product From Cart
    Wait Until Element Is Visible    ${DELETE_CART_BTN}    ${TIMEOUT}
    Execute Javascript    document.querySelector(".cart_quantity_delete").click()
    Wait Until Page Contains    Cart is empty    ${TIMEOUT}

Proceed To Checkout
    Wait Until Element Is Visible    ${PROCEED_CHECKOUT}    ${TIMEOUT}
    Click Element    ${PROCEED_CHECKOUT}