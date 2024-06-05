*** Settings ***
Library           SeleniumLibrary
Library           Collections
Resource          ../EnvCMA/envi_cma.robot

*** Variables ***
&{sale}           user=phi.lh    password=Golive123    fullname=Lê Hoàng Phi - TSSGN3
&{sm}             user=huong.lt2    password=Golive123    fullname=Lê Thị Hường - SM TSSGN3
&{dsd}            user=hong.lta1    password=Golive123    fullname=Lê Thị Ánh Hồng - DSD

*** Keywords ***
Fill env CRM
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_CRM_URL}    Create Dictionary    staging=https://kvcrm-staging.kvpos.com/    live=https://kvcrm.kiotviet.vn/    dev=https://kvcrm.kvpos.com/
    ${DICT_CRM_API_URL}    Create Dictionary    staging=https://kvweb-api-stg.kvip.fun    live= https://kvweb-api.kiotapi.com    dev=https://kvweb-api-dev.kvip.fun
    ${DICT_CRM_USER_SALE}    Create Dictionary    staging=${sale}    live=1    dev=2
    ${DICT_CRM_USER_SM}    Create Dictionary    staging=${sm}    live=1    dev=2
    ${DICT_CRM_USER_DSD}    Create Dictionary    staging=${dsd}    live=1    dev=2
    ${CRM_URL}    Get From Dictionary    ${DICT_CRM_URL}    ${env}
    ${CRM_API_URL}    Get From Dictionary    ${DICT_CRM_API_URL}    ${env}
    ${CRM_USER_SALE}    Get From Dictionary    ${DICT_CRM_USER_SALE}    ${env}
    ${CRM_USER_SM}    Get From Dictionary    ${DICT_CRM_USER_SM}    ${env}
    ${CRM_USER_DSD}    Get From Dictionary    ${DICT_CRM_USER_DSD}    ${env}
    Set Global Variable    \${CRM_URL}    ${CRM_URL}
    Set Global Variable    \${CRM_API_URL}    ${CRM_API_URL}
    Set Global Variable    \${CRM_USER_SALE}    ${CRM_USER_SALE}
    Set Global Variable    \${CRM_USER_SM}    ${CRM_USER_SM}
    Set Global Variable    \${CRM_USER_DSD}    ${CRM_USER_DSD}

Init test environment CRM
    [Arguments]    ${env}
    Fill env CRM    ${env}
    Fill env CMA    ${env}

Before test giao dien CRM
    open browser    ${CRM_URL}    Chrome
    Maximize Browser Window
    sleep    2s

After test giao dien CRM
    Close browser
