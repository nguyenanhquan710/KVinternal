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
    ${DICT_CMA_URL}    Create Dictionary    staging=https://{0}.kvpos.com/man/    live=https://{0}.kiotviet.vn/man    dev=https://{0}.kvpos.com:8443/man/
    ${DICT_CMA_API_URL}    Create Dictionary    staging=https://api-man.kvpos.com/api    live= https://kvweb-api.kiotapi.com    dev=https://api-man.kvpos.com:8443/api
    ${DICT_KMA_API_URL2}    Create Dictionary    staging=https://open-kma-stg.kvip.fun    live=0    dev=https://open-kma-dev.kvip.fun
    ${DICT_KMA_API_URL}    Create Dictionary    staging=https://portal-kma-stg.kvip.fun    live=0    dev=https://portal-kma-dev.kvip.fun
    ${DICT_QLKV_URL}    Create Dictionary    staging=https://qlkv.kvpos.com/    live=0    dev=https://qlkv.kvpos.com:8443/
    ${DICT_KEIVI_CMA_URL}    Create Dictionary    staging=https://{0}.kvpos.com/man/    live=https://{0}.keivi.com/man    dev=https://{0}.kvpos.com:8443/man/
    ${CMA_URL}    Get From Dictionary    ${DICT_CMA_URL}    ${env}
    ${CMA_API_URL}    Get From Dictionary    ${DICT_CMA_API_URL}    ${env}
    ${KMA_API_URL}    Get From Dictionary    ${DICT_KMA_API_URL}    ${env}
    ${KMA_API_URL2}    Get From Dictionary    ${DICT_KMA_API_URL2}    ${env}
    ${QLKV_URL}    Get From Dictionary    ${DICT_QLKV_URL}    ${env}
    ${KEIVI_CMA_URL}    Get From Dictionary    ${DICT_KEIVI_CMA_URL}    ${env}
    Set Global Variable    \${CMA_URL}    ${CMA_URL}
    Set Global Variable    \${CMA_API_URL}    ${CMA_API_URL}
    Set Global Variable    \${KMA_API_URL}    ${KMA_API_URL}
    Set Global Variable    \${KMA_API_URL2}    ${KMA_API_URL2}
    Set Global Variable    \${QLKV_URL}    ${QLKV_URL}
    Set Global Variable    \${KEIVI_CMA_URL}    ${KEIVI_CMA_URL}

Init test CMA environment
    [Arguments]    ${retailer_code}
    ${token_value}    ${cookies_value}    Get bearer token cma from api    ${retailer_code}
    Set Global Variable    \${bearertoken}    ${token_value}
    Set Global Variable    \${resp.cookies}    ${cookies_value}
