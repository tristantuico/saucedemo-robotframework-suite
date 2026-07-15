*** Settings ***
Documentation     Login flow coverage across all SauceDemo user types.
Resource          ../resources/keywords.robot
Suite Setup       Open SauceDemo
Suite Teardown    Close SauceDemo
Test Setup        Go To    ${BASE_URL}

*** Test Cases ***
Standard User Can Log In
    Login As Standard User
    Wait Until Element Is Visible    ${INVENTORY_LIST}
    Page Should Contain    Sauce Labs Backpack

Locked Out User Is Blocked With Correct Message
    Login As    ${LOCKED_USER}
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Should Contain    ${ERROR_MESSAGE}    Sorry, this user has been locked out.

Problem User Can Log In But Renders Broken Images
    Login As    ${PROBLEM_USER}
    Wait Until Element Is Visible    ${INVENTORY_LIST}
    # Known SauceDemo quirk: problem_user swaps product images between items.
    # This is asserted in ui_bugs.robot rather than here.
    Page Should Contain    Sauce Labs Backpack

Performance Glitch User Eventually Reaches Inventory
    Login As    ${GLITCH_USER}
    Wait Until Element Is Visible    ${INVENTORY_LIST}    timeout=10s
    Page Should Contain    Sauce Labs Backpack

Error User Can Log In
    Login As    ${ERROR_USER}
    Wait Until Element Is Visible    ${INVENTORY_LIST}
    Page Should Contain    Sauce Labs Backpack

Visual User Can Log In
    Login As    ${VISUAL_USER}
    Wait Until Element Is Visible    ${INVENTORY_LIST}
    Page Should Contain    Sauce Labs Backpack

Invalid Credentials Are Rejected
    Login As    invalid_user    wrong_password
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Should Contain    ${ERROR_MESSAGE}    Username and password do not match
