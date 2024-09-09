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
    ${CMA_URL}    Get From Dictionary    ${DICT_CMA_URL}    ${env}
    ${CMA_API_URL}    Get From Dictionary    ${DICT_CMA_API_URL}    ${env}
    ${KMA_API_URL}    Get From Dictionary    ${DICT_KMA_API_URL}    ${env}
    ${KMA_API_URL2}    Get From Dictionary    ${DICT_KMA_API_URL2}    ${env}
    ${QLKV_URL}    Get From Dictionary    ${DICT_QLKV_URL}    ${env}
    Set Global Variable    \${CMA_URL}    ${CMA_URL}
    Set Global Variable    \${CMA_API_URL}    ${CMA_API_URL}
    Set Global Variable    \${KMA_API_URL}    ${KMA_API_URL}
    Set Global Variable    \${KMA_API_URL2}    ${KMA_API_URL2}
    Set Global Variable    \${QLKV_URL}    ${QLKV_URL}

Init test CMA environment
    [Arguments]    ${retailer_code}
    ${token_value}    ${cookies_value}    Get bearer token cma from api    ${retailer_code}
