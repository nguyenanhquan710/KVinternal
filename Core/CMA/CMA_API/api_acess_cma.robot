*** Settings ***
Library           SeleniumLibrary
Library           Collections
Library           RequestsLibrary
Library           JSONLibrary

*** Keywords ***
Get bearer token cma from api
    [Arguments]    ${retailer_code}
    ${headers1}=    Create Dictionary    Content-Type=application/json    Retailer=${retailer_code}
    Create Session    ali    ${CMA_API_URL}    headers=${headers1}    verify=True
    Should Be Equal As Strings    ${resp.status_code}    200
    Log    ${resp.json()}
    Log    ${resp.cookies}
    ${bearertoken}    Get Value From Json    ${resp.json()}    $..BearerToken
    Log    ${bearertoken}
    ${bearertoken}=    Set variable    ${bearertoken}[0]
    ${bearertoken}=    Catenate    Bearer    ${bearertoken}
    Log    ${bearertoken}
    Return From Keyword    ${bearertoken}    ${resp.cookies}

    [Arguments]    ${ENDPOINT}
    [Timeout]
    ${header}    Create Dictionary    Authorization=${bearertoken}
    ${params}    Create Dictionary    format=json
    Create Session    lolo    ${KMA_API_URL}    cookies=${resp.cookies}
    ${resp1}=    RequestsLibrary.Get Request    lolo    ${ENDPOINT}    params=${params}    headers=${header}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Return From Keyword    ${resp1}    ${resp1.status_code}

Get data from kma api
    [Arguments]    ${ENDPOINT}    ${json_path}
    FOR    ${time}    IN RANGE    5
        Exit For Loop If    '${resp1.status_code}'=='200'
    END
    ${get_raw_data}    Get Value From Json    ${resp1.json()}    ${json_path}
    ${result} =    Evaluate    $get_raw_data[0] if $get_raw_data else 0
    ${result} =    Evaluate    $result or 0
    Return From Keyword    ${result}
