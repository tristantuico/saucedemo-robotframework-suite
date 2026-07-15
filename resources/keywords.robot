*** Settings ***
Documentation     Shared keywords for the SauceDemo UI regression suite.
Library           SeleniumLibrary

*** Variables ***
${BASE_URL}       https://www.saucedemo.com/
${BROWSER}        headlesschrome

# SauceDemo standard test accounts
${STANDARD_USER}      standard_user
${LOCKED_USER}        locked_out_user
${PROBLEM_USER}       problem_user
${GLITCH_USER}        performance_glitch_user
${ERROR_USER}         error_user
${VISUAL_USER}        visual_user
${PASSWORD}           secret_sauce

# Locators
${USERNAME_FIELD}     id:user-name
${PASSWORD_FIELD}     id:password
${LOGIN_BUTTON}       id:login-button
${ERROR_MESSAGE}      css:h3[data-test="error"]
${INVENTORY_LIST}     css:.inventory_list
${CART_BADGE}         css:.shopping_cart_badge
${CART_LINK}          css:.shopping_cart_link
${SORT_DROPDOWN}      id:product_sort_container
${CHECKOUT_BUTTON}    id:checkout
${FIRST_NAME_FIELD}   id:first-name
${LAST_NAME_FIELD}    id:last-name
${POSTAL_CODE_FIELD}  id:postal-code
${CONTINUE_BUTTON}    id:continue
${FINISH_BUTTON}      id:finish
${COMPLETE_HEADER}    css:.complete-header

*** Keywords ***
Open SauceDemo
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window

Login As
    [Arguments]    ${username}    ${password}=${PASSWORD}
    Input Text      ${USERNAME_FIELD}    ${username}
    Input Text      ${PASSWORD_FIELD}    ${password}
    Click Button     ${LOGIN_BUTTON}

Login As Standard User
    Login As    ${STANDARD_USER}

Add Product To Cart By Name
    [Arguments]    ${product_name}
    ${button_id}=    Set Variable    add-to-cart-${product_name}
    Click Button    id:${button_id}

Get Cart Count
    ${count}=    Get Text    ${CART_BADGE}
    RETURN    ${count}

Go To Cart
    Click Element    ${CART_LINK}

Fill Checkout Information
    [Arguments]    ${first_name}    ${last_name}    ${postal_code}
    Input Text     ${FIRST_NAME_FIELD}     ${first_name}
    Input Text     ${LAST_NAME_FIELD}      ${last_name}
    Input Text     ${POSTAL_CODE_FIELD}    ${postal_code}
    Click Button   ${CONTINUE_BUTTON}

Close SauceDemo
    Close Browser
