*** Settings ***
Library    SeleniumLibrary
Resource   ../common.robot
Resource   ProductPage.robot
Resource   CartPage.robot

*** Variables ***
${PROCEED_CHECKOUT}        xpath://a[contains(text(),'Proceed To Checkout')]
${PLACE_ORDER_BTN}         xpath://a[contains(text(),'Place Order')]

${NAME_ON_CARD}            xpath://input[@name='name_on_card']
${CARD_NUMBER}             xpath://input[@name='card_number']
${CVC}                     xpath://input[@name='cvc']
${EXP_MONTH}               xpath://input[@name='expiry_month']
${EXP_YEAR}                xpath://input[@name='expiry_year']
${PAY_CONFIRM_BTN}         xpath://button[@id='submit']

${ADDRESS_DETAILS_TITLE}   xpath://h2[contains(text(),'Address Details')]
${ORDER_REVIEW_TITLE}      xpath://h2[contains(text(),'Review Your Order')]
${PAYMENT_PAGE_TITLE}      xpath://h2[contains(text(),'Payment')]
${ORDER_PLACED_TITLE}      xpath://b[contains(text(),'Order Placed!')]

${CHECKOUT_LOGIN_MODAL}        xpath://p[contains(text(),'Register / Login account to proceed on checkout')]
${CONTINUE_ON_CART_BUTTON}     xpath://button[contains(text(),'Continue On Cart')]

*** Keywords ***
Add Product Then Open Checkout
    Navigate To Products
    Add First Product And View Cart
    Wait Until Element Is Visible    ${PROCEED_CHECKOUT}    ${TIMEOUT}
    Execute Javascript    document.querySelector(".check_out").click()
    Verify Checkout Page Displayed

Add Product Then Open Checkout Without Login
    Navigate To Products
    Add First Product And View Cart
    Wait Until Element Is Visible    ${PROCEED_CHECKOUT}    ${TIMEOUT}
    Execute Javascript    document.querySelector(".check_out").click()

Verify Checkout Login Modal Displayed
    Wait Until Element Is Visible    ${CHECKOUT_LOGIN_MODAL}    ${TIMEOUT}
    Wait Until Element Is Visible    ${CONTINUE_ON_CART_BUTTON}    ${TIMEOUT}

Verify Checkout Page Displayed
    Wait Until Element Is Visible    ${ADDRESS_DETAILS_TITLE}    ${TIMEOUT}

Verify Address Details Displayed
    Wait Until Element Is Visible    ${ADDRESS_DETAILS_TITLE}    ${TIMEOUT}

Verify Order Summary Displayed
    Wait Until Element Is Visible    ${ORDER_REVIEW_TITLE}    ${TIMEOUT}

Open Payment Page
    Wait Until Element Is Visible    ${PLACE_ORDER_BTN}    ${TIMEOUT}
    Execute Javascript    document.querySelector("a[href='/payment']").click()
    Verify Payment Page Displayed

Verify Payment Page Displayed
    Wait Until Element Is Visible    ${NAME_ON_CARD}    ${TIMEOUT}
    Wait Until Element Is Visible    ${CARD_NUMBER}    ${TIMEOUT}
    Wait Until Element Is Visible    ${CVC}    ${TIMEOUT}
    Wait Until Element Is Visible    ${EXP_MONTH}    ${TIMEOUT}
    Wait Until Element Is Visible    ${EXP_YEAR}    ${TIMEOUT}

Fill Valid Payment
    Input Text    ${NAME_ON_CARD}    Nguyen Huyen
    Input Text    ${CARD_NUMBER}     4111111111111111
    Input Text    ${CVC}             123
    Input Text    ${EXP_MONTH}       12
    Input Text    ${EXP_YEAR}        2030

Submit Payment
    Execute Javascript    document.querySelector("#submit").click()

Verify Order Placed Successfully
    Wait Until Element Is Visible    ${ORDER_PLACED_TITLE}    ${TIMEOUT}

Verify Order Is Not Placed
    Element Should Not Be Visible    ${ORDER_PLACED_TITLE}

Complete Checkout
    Add Product Then Open Checkout
    Open Payment Page
    Fill Valid Payment
    Submit Payment
    Verify Order Placed Successfully

Checkout Empty Card Name
    Add Product Then Open Checkout
    Open Payment Page
    Input Text    ${CARD_NUMBER}    4111111111111111
    Input Text    ${CVC}            123
    Input Text    ${EXP_MONTH}      12
    Input Text    ${EXP_YEAR}       2030
    Submit Payment

Checkout Empty Card Number
    Add Product Then Open Checkout
    Open Payment Page
    Input Text    ${NAME_ON_CARD}   Nguyen Huyen
    Input Text    ${CVC}            123
    Input Text    ${EXP_MONTH}      12
    Input Text    ${EXP_YEAR}       2030
    Submit Payment

Checkout Empty CVC
    Add Product Then Open Checkout
    Open Payment Page
    Input Text    ${NAME_ON_CARD}   Nguyen Huyen
    Input Text    ${CARD_NUMBER}    4111111111111111
    Input Text    ${EXP_MONTH}      12
    Input Text    ${EXP_YEAR}       2030
    Submit Payment

Checkout Empty Expiry Month
    Add Product Then Open Checkout
    Open Payment Page
    Input Text    ${NAME_ON_CARD}   Nguyen Huyen
    Input Text    ${CARD_NUMBER}    4111111111111111
    Input Text    ${CVC}            123
    Input Text    ${EXP_YEAR}       2030
    Submit Payment

Checkout Expired Card
    Add Product Then Open Checkout
    Open Payment Page

    Input Text    ${NAME_ON_CARD}    Nguyen Huyen
    Input Text    ${CARD_NUMBER}     4111111111111111
    Input Text    ${CVC}             123
    Input Text    ${EXP_MONTH}       01
    Input Text    ${EXP_YEAR}        2020

    Submit Payment