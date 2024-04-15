*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
Fill env CRM
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_CRM_URL}    Create Dictionary    staging=https://kvcrm-staging.kvpos.com/    live=https://kvcrm.kiotviet.vn/    dev=https://kvcrm.kvpos.com/
    ${DICT_CRM_API_URL}    Create Dictionary    staging=https://kvweb-api-stg.kvip.fun    live= https://kvweb-api.kiotapi.com    dev=https://kvweb-api-dev.kvip.fun
    ${CRM_URL}    Get From Dictionary    ${DICT_CRM_URL}    ${env}
    ${CRM_API_URL}    Get From Dictionary    ${DICT_CRM_API_URL}    ${env}
    Set Global Variable    \${CRM_URL}    ${CRM_URL}
    Set Global Variable    \${CRM_API_URL}    ${CRM_API_URL}

Init test environment CRM
    [Arguments]    ${env}
    Fill env CRM    ${env}

Before test giao dien CRM
    open browser    ${CRM_URL}    Chrome
    Maximize Browser Window
    sleep    2s

After test giao dien CRM
    Close browser
