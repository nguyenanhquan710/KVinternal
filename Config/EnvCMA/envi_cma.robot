*** Settings ***
Library           SeleniumLibrary
Library           Collections
Library           RequestsLibrary
Library           JSONLibrary
Resource          ../../Core/CMA/CMA_API/api_acess_cma.robot

*** Keywords ***
Fill env CMA
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_CMA_URL}    Create Dictionary    staging=https://{0}.kvpos.com:8443/man/    live=https://www.kiotviet.vn/    dev=https://kvweb-dev.kvip.fun/
    ${DICT_CMA_URL}    Create Dictionary    staging=https://{0}.kvpos.com/man/    live=https://www.kiotviet.vn/    dev=https://kvweb-dev.kvip.fun/
    ${DICT_CMA_API_URL}    Create Dictionary    staging=https://api-man.kvpos.com:8443    live= https://kvweb-api.kiotapi.com    dev=https://kvweb-api-dev.kvip.fun
    ${DICT_KMA_API_URL}    Create Dictionary    staging=https://portal-kma-dev.kvip.fun    live=0    dev=0
    ${CMA_URL}    Get From Dictionary    ${DICT_CMA_URL}    ${env}
    ${CMA_API_URL}    Get From Dictionary    ${DICT_CMA_API_URL}    ${env}
    ${KMA_API_URL}    Get From Dictionary    ${DICT_KMA_API_URL}    ${env}
    Set Global Variable    \${CMA_URL}    ${CMA_URL}
    Set Global Variable    \${CMA_API_URL}    ${CMA_API_URL}
    Set Global Variable    \${KMA_API_URL}    ${KMA_API_URL}

Init test CMA environment
    [Arguments]    ${retailer_code}
    ${token_value}    ${cookies_value}    Get bearer token cma from api    ${retailer_code}
    ${bearertoken}    Set Global Variable    \${bearertoken}    ${token_value}
    ${resp.cookies}    Set Global Variable    \${resp.cookies}    ${cookies_value}
