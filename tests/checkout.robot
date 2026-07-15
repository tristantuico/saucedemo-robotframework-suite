*** Settings ***
Documentation     Checkout flow: form validation, order summary, confirmation.
Resource          ../resources/keywords.robot
Suite Setup       Open SauceDemo
Suite Teardown    Close SauceDemo
Test Setup        Standard Checkout Setup

*** Keywords ***
Standard Checkout Setup
    Login As Standard User
    Add Product To Cart By Name    sauce-labs-backpack
    Go To Cart
    Click Button    ${CHECKOUT_BUTTON}

*** Test Cases ***
Checkout Requires First Name
    Input Text     ${LAST_NAME_FIELD}      Tuico
    Input Text     ${POSTAL_CODE_FIELD}    1100
    Click Button    ${CONTINUE_BUTTON}
    Element Should Contain    ${ERROR_MESSAGE}    Error: First Name is required

Checkout Requires Last Name
    Input Text     ${FIRST_NAME_FIELD}     Tristan
    Input Text     ${POSTAL_CODE_FIELD}    1100
    Click Button    ${CONTINUE_BUTTON}
    Element Should Contain    ${ERROR_MESSAGE}    Error: Last Name is required

Checkout Requires Postal Code
    Input Text     ${FIRST_NAME_FIELD}    Tristan
    Input Text     ${LAST_NAME_FIELD}     Tuico
    Click Button    ${CONTINUE_BUTTON}
    Element Should Contain    ${ERROR_MESSAGE}    Error: Postal Code is required

Valid Checkout Information Proceeds To Overview
    Fill Checkout Information    Tristan    Tuico    1100
    Page Should Contain    Payment Information
    Page Should Contain    Shipping Information

Order Summary Reflects Correct Item Total
    Fill Checkout Information    Tristan    Tuico    1100
    Page Should Contain    Item total: $29.99
    Page Should Contain    Tax: $2.40
    Page Should Contain    Total: $32.39

Completing Order Shows Confirmation
    Fill Checkout Information    Tristan    Tuico    1100
    Click Button    ${FINISH_BUTTON}
    Wait Until Element Is Visible    ${COMPLETE_HEADER}
    Element Should Contain    ${COMPLETE_HEADER}    Thank you for your order!
