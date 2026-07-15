*** Settings ***
Documentation     Product sorting and cart operations.
Resource          ../resources/keywords.robot
Suite Setup       Open SauceDemo
Suite Teardown    Close SauceDemo
Test Setup        Login As Standard User

*** Test Cases ***
Products Sort By Name A To Z By Default
    ${names}=    Get WebElements    css:.inventory_item_name
    ${first}=    Get Text    ${names}[0]
    Should Be Equal    ${first}    Sauce Labs Backpack

Products Sort By Price Low To High
    Select From List By Label    ${SORT_DROPDOWN}    Price (low to high)
    ${prices}=    Get WebElements    css:.inventory_item_price
    ${first}=     Get Text    ${prices}[0]
    Should Be Equal    ${first}    $7.99

Products Sort By Price High To Low
    Select From List By Label    ${SORT_DROPDOWN}    Price (high to low)
    ${prices}=    Get WebElements    css:.inventory_item_price
    ${first}=     Get Text    ${prices}[0]
    Should Be Equal    ${first}    $49.99

Adding Single Item Updates Cart Badge
    Add Product To Cart By Name    sauce-labs-backpack
    ${count}=    Get Cart Count
    Should Be Equal As Strings    ${count}    1

Adding Multiple Items Updates Cart Badge Correctly
    Add Product To Cart By Name    sauce-labs-backpack
    Add Product To Cart By Name    sauce-labs-bike-light
    Add Product To Cart By Name    sauce-labs-bolt-t-shirt
    ${count}=    Get Cart Count
    Should Be Equal As Strings    ${count}    3

Removing Item Decreases Cart Badge
    Add Product To Cart By Name    sauce-labs-backpack
    Add Product To Cart By Name    sauce-labs-bike-light
    Click Button    id:remove-sauce-labs-backpack
    ${count}=    Get Cart Count
    Should Be Equal As Strings    ${count}    1

Cart Page Lists Added Items
    Add Product To Cart By Name    sauce-labs-backpack
    Go To Cart
    Page Should Contain    Sauce Labs Backpack
