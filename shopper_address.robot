*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../auth/bearer_token.robot

Test Setup   Get Bearer Token

*** Test Cases ***
get all the addresses
    Create Session   shopper_session   ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/address  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Add a new address
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...   addressId= 77
    ...  buildingInfo= manu marg
    ...  city= alwar
    ...  country= india
    ...  landmark= MH hospital
    ...  name= Sunil Kumar
    ...  phone= 7014567890
    ...  pincode= 301001
    ...  state= rajasthan
    ...  streetInfo= 123
    ...  type= home

    ${response}=  POST On Session  shopper_session  /shoppers/${SHOPPER_ID}/address  json=${payload}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  201

    ${body}=  Set Variable  ${response.json()}

    ${address_id}=  Get From Dictionary  ${body}[data]  addressId
    Log To Console    ${body}

    Set Suite Variable    ${ADDRESS_ID}   ${address_id}

get address by addressId
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}
    
update the address
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}
    
    ${payload}=  Create Dictionary
    ...  addressId= ${ADDRESS_ID}
    ...  buildingInfo= manu marg
    ...  city= Alwar
    ...  country= india
    ...  landmark= MH hospital
    ...  name= Sunil Kumar
    ...  phone= 7014567890
    ...  pincode= 301001
    ...  state= rajasthan
    ...  streetInfo= 123
    ...  type= home

    ${response}=  PUT On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  json=${payload}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}
    
delete the address
    Create Session  shopper_session  ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  DELETE On Session  shopper_session  /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  204

