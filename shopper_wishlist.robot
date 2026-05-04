*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../auth/bearer_token.robot

Test Setup   Get Bearer Token

*** Test Cases ***
Get all the products from wishlist
    Create Session   shopper_session   ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Add a product to wishlist
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}
    
    ${payload}=  Create Dictionary
    ...  productId= 51
    ...  quantity= 1
    
    ${response}=  POST On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist  json=${payload}  headers=${header}
    
    Should Be Equal As Integers  ${response.status_code}  201
    
    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}
    
    ${product_id}=  Get From Dictionary  ${body}[data]  productId
    Set Suite Variable    ${PRODUCT_ID}   ${product_id}

Delete a product from wishlist
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  DELETE On Session  shopper_session  /shoppers/${SHOPPER_ID}/wishlist/${PRODUCT_ID}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  204