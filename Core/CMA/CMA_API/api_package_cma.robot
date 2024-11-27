*** Settings ***
Library           SeleniumLibrary
Library           Collections
Library           RequestsLibrary
Library           JSONLibrary

*** Keywords ***
Post create new usecase goi ho tro
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":1,"is_receive_contract":false}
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
    [Arguments]    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    ${credential}=    Set variable    {"event":"qr_status","payload":{"id":${order_id},"merchant_id":"${retailer_id}","merchant_code":"Cma","status":"COMPLETED","amount":${amount},"uuid":"${kf_request_id}","sub_transaction_id":1,"sub_transaction_amount":${amount},"transaction_time":1723455433000,"transaction_method":"VIETQR","content":"${bank_transfer_content}","created_at":"2024-01-09T10:19:21.77572+07:00","partner_trans_id":"3355874476"}}
    ${headers1}=    Create Dictionary    Content-Type=application/json    X-API-Key=EWQMz0oOPVg57NPWADAXNVfbu67yif85aTN3wjrdi7ICxgaf.oWyDsp6fWNwsPnfNFs2Q7w
    ${uri}    Set variable    /v1/payments/webhook
    Create Session    ali    ${KMA_API_URL2}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    ${uri}    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200

Post create new usecase goi chuyen nghiep
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":2,"is_receive_contract":false}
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

post thanh toan webhook goi chuyen nghiep
    [Arguments]    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}
    ${credential}=    Set variable    {"event":"qr_status","payload":{"id":${order_id},"merchant_id":"${retailer_id}","merchant_code":"Cma","status":"COMPLETED","amount":3240000,"uuid":"${kf_request_id}","sub_transaction_id":1,"sub_transaction_amount":3240000,"transaction_time":1723455433000,"transaction_method":"VIETQR","content":"${bank_transfer_content}","created_at":"2024-01-09T10:19:21.77572+07:00","partner_trans_id":"3355874476"}}
    ${headers1}=    Create Dictionary    Content-Type=application/json    X-API-Key=EWQMz0oOPVg57NPWADAXNVfbu67yif85aTN3wjrdi7ICxgaf.oWyDsp6fWNwsPnfNFs2Q7w
    ${uri}    Set variable    /v1/payments/webhook
    Create Session    ali    ${KMA_API_URL2}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    ${uri}    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200

Post create new usecase goi cao cap
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":3,"is_receive_contract":false}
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

Post thanh toan webhook goi cao cap
    [Arguments]    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}
    ${credential}=    Set variable    {"event":"qr_status","payload":{"id":${order_id},"merchant_id":"${retailer_id}","merchant_code":"Cma","status":"COMPLETED","amount":5880000,"uuid":"${kf_request_id}","sub_transaction_id":1,"sub_transaction_amount":5880000,"transaction_time":1723455433000,"transaction_method":"VIETQR","content":"${bank_transfer_content}","created_at":"2024-01-09T10:19:21.77572+07:00","partner_trans_id":"3355874476"}}
    ${headers1}=    Create Dictionary    Content-Type=application/json    X-API-Key=EWQMz0oOPVg57NPWADAXNVfbu67yif85aTN3wjrdi7ICxgaf.oWyDsp6fWNwsPnfNFs2Q7w
    ${uri}    Set variable    /v1/payments/webhook
    Create Session    ali    ${KMA_API_URL2}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    ${uri}    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200

Get retailer package info
    [Arguments]    ${retailer_id}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    ${uri}    Set variable    /v1/merchants/byRetailerId/${retailer_id}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}
    ${resp}=    Get Request    ali    ${uri}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${package_name}    Get Value From Json    ${resp.json()}    $..active_package_name
    Return from keyword    ${package_name}[0]

Post create renew usecase goi chuyen nghiep
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":2,"is_receive_contract":false}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    /v1/orders/createRenewUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Post create renew usecase goi ho tro
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":1,"is_receive_contract":false}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    /v1/orders/createRenewUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Post create renew usecase goi cao cap
    [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":3,"is_receive_contract":false}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    /v1/orders/createRenewUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Post create topup usecase nap tien
    [Arguments]    ${price}
    ${credential}=    Set variable    {"price":${price}}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    /v1/orders/createTopupUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Get so du vi
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    ${uri}    Set variable    /v1/wallets/retrieveBalance
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}
    ${resp}=    Get Request    ali    ${uri}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${price}    Get Value From Json    ${resp.json()}    $..amount
    Return from keyword    ${price}[0]


Post create upgrade goi chuyen nghiep
     [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":2,"is_receive_contract":false}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    v1/orders/createUpgradeUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]

Post create upgrade goi cao cap
     [Arguments]    ${retailer_id}    ${year}
    ${credential}=    Set variable    {"retailer_id":${retailer_id},"year_count":${year},"package_id":3,"is_receive_contract":false}
    ${headers1}=    Create Dictionary    Content-Type=application/json    authorization=${bearertoken}
    Create Session    ali    ${KMA_API_URL}    headers=${headers1}    verify=True
    ${resp}=    Post Request    ali    v1/orders/createUpgradeUsecase    data=${credential}
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    ${ref_id}    Get Value From Json    ${resp.json()}    $..ref_id
    Log    ${ref_id}
    ${order_id}    Get Value From Json    ${resp.json()}    $..id
    Log    ${ref_id}
    Return from keyword    ${order_id}[0]    ${ref_id}[0]
