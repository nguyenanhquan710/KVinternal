*** Settings ***
Library           RequestsLibrary
Library           JSONLibrary
Library           pabot.PabotLib

*** Keywords ***
Get request and validate status code
    [Arguments]    ${END_POINT}
    [Timeout]    3 minutes
    ${header}    Create Dictionary    Accept=application/json
    Create Session    lolo    ${WEBSITE_API_URL}
    ${resp1}=    RequestsLibrary.Get Request    lolo    ${END_POINT}    headers=${header}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Return From Keyword    ${resp1}    ${resp1.status_code}

Get data from api
    [Arguments]    ${END_POINT}    ${json_path}
    FOR    ${time}    IN RANGE    5
        ${resp1}    ${resp1.status_code}    Get Request and validate status code    ${END_POINT}
        Exit For Loop If    '${resp1.status_code}'=='200'
    END
    ${get_raw_data}    Get Value From Json    ${resp1.json()}    ${json_path}
    ${result} =    Evaluate    $get_raw_data[0] if $get_raw_data else 0
    ${result} =    Evaluate    $result or 0
    Return From Keyword    ${result}
