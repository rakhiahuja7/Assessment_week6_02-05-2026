*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../auth/bearer_token.robot


Test Setup   Get Bearer Token

*** Test Cases ***

Get all the products from the cart
    Create Session   cart_session   ${BASE_URL}  verify=False

    ${header}=  Create Dictionary   Authorization=Bearer ${token}

    ${response}=  GET On Session   cart_session   /shoppers/${SHOPPER_ID}/carts   headers=${header}

    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}


Add a product to the cart
    Create Session   cart_session   ${BASE_URL}  verify=False

    ${header}=  Create Dictionary   Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...  productId=87
    ...  quantity=1

    ${response}=  POST On Session   cart_session   /shoppers/${SHOPPER_ID}/carts   json=${payload}   headers=${header}

    Should Be Equal As Integers    ${response.status_code}    201

    ${body}=  Set Variable  ${response.json()}
    ${product_id}=  Get From Dictionary    ${body}[data]   productId

    Log To Console    ${body}

    Set Suite Variable    ${PRODUCT_ID}    ${product_id}


Update a product in the cart
    Create Session   cart_session   ${BASE_URL}  verify=False

    ${header}=  Create Dictionary   Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...  productId=68
    ...  quantity=2

    ${response}=  PUT On Session   cart_session   /shoppers/${SHOPPER_ID}/carts/505160   json=${payload}   headers=${header}

    Should Be Equal As Integers    ${response.status_code}    200

Delete a product from cart
    Create Session   cart_session   ${BASE_URL}  verify=False

    ${header}=  Create Dictionary   Authorization=Bearer ${token}

    ${response}=  DELETE On Session   cart_session   /shoppers/${SHOPPER_ID}/carts/${PRODUCT_ID}   headers=${header}

    Should Be Equal As Integers    ${response.status_code}    200
