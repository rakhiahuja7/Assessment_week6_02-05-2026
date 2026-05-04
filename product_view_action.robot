*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../auth/bearer_token.robot

Test Setup   Get Bearer Token

*** Test Cases ***
Returns all the default products
    Create Session   product_session   ${BASE_URL}  verify=False
    ${qa_zoneId}   Create Dictionary    zoneId=ABC123

    ${header}=  Create Dictionary   Authorization=Bearer ${token}

    ${response}=  GET On Session   product_session   /products/alpha   params=${qa_zoneId}   headers=${header}

    Should Be Equal As Integers    ${response.status_code}    200

    Log To Console    ${response.json()}