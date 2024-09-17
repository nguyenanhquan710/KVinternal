*** Settings ***
Library           SeleniumLibrary
Library           Collections
Library           RequestsLibrary
Library           JSONLibrary

*** Keywords ***
Post create new usecase goi ho tro
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    /v1/orders/createNewUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Post continue payment
    [Arguments]    ${order_id}
    ${credential}=    Set variable    {"transfer_method":"BANK"}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    ${uri}    Set variable    /v1/orders/${order_id}/continuePayment
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    ${uri}    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${kf_request_id}    Get Value From Json    ${resp.json()}    $..kf_request_id
    Log    ${kf_request_id}
    ${bank_transfer_content}    Get Value From Json    ${resp.json()}    $..bank_transfer_content
    Log    ${bank_transfer_content}
    Return from keyword    ${kf_request_id}[0]    ${bank_transfer_content}[0]

Post thanh toan webhook
    [Arguments]    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}
    ${headers1}=    Create Dictionary    Content-Type=application/json    X-API-Key=EWQMz0oOPVg57NPWADAXNVfbu67yif85aTN3wjrdi7ICxgaf.oWyDsp6fWNwsPnfNFs2Q7w
    ${uri}    Set variable    /v1/payments/webhook
    Create Session    ali    ${KMA_API_URL2}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    ${uri}    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
