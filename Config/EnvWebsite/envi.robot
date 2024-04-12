*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
Fill env
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_WEBSITE_URL}    Create Dictionary    staging=https://kvweb-stg.kvip.fun/    live=https://www.kiotviet.vn/    dev=https://kvweb-dev.kvip.fun/
    ${DICT_WEBSITE_API_URL}    Create Dictionary    staging=https://kvweb-api-stg.kvip.fun    live= https://kvweb-api.kiotapi.com    dev=https://kvweb-api-dev.kvip.fun
    ${WEBSITE_URL}    Get From Dictionary    ${DICT_WEBSITE_URL}    ${env}
    ${WEBSITE_API_URL}    Get From Dictionary    ${DICT_WEBSITE_API_URL}    ${env}
    Set Global Variable    \${WEBSITE_URL}    ${WEBSITE_URL}
    Set Global Variable    \${WEBSITE_API_URL}    ${WEBSITE_API_URL}

Init test environment
    [Arguments]    ${env}
    Fill env    ${env}

Before test giao dien
    open browser    ${WEBSITE_URL}    Chrome
    Maximize Browser Window
    sleep    2s

After test giao dien
    Close browser

Before test giao dien mobile
    Open Browser    ${WEBSITE_URL}    gc
    Set Window Size    375    812
    Reload Page
    Sleep    1s
