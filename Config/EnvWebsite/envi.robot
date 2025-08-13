*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
Fill env
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_WEBSITE_URL}    Create Dictionary    staging=https://kvweb-stg.kvip.fun/    live=https://www.kiotviet.vn/    dev=https://kvweb-dev.kvip.fun/
    ${DICT_WEBSITE_API_URL}    Create Dictionary    staging=https://kvweb-api-stg.kvip.fun    live= https://kvweb-api.kiotapi.com    dev=https://kvweb-api-dev.kvip.fun
    ${DICT_GLOBAL_URL}    Create Dictionary    staging=1    live=https://global.kiotviet.vn/    dev=https://global-dev.kvip.fun/
    ${WEBSITE_URL}    Get From Dictionary    ${DICT_WEBSITE_URL}    ${env}
    ${WEBSITE_API_URL}    Get From Dictionary    ${DICT_WEBSITE_API_URL}    ${env}
    ${GLOBAL_URL}    Get From Dictionary    ${DICT_GLOBAL_URL}    ${env}
    Set Global Variable    \${WEBSITE_URL}    ${WEBSITE_URL}
    Set Global Variable    \${WEBSITE_API_URL}    ${WEBSITE_API_URL}
    Set Global Variable    \${GLOBAL_URL}    ${GLOBAL_URL}

Init test environment
    [Arguments]    ${env}
    Fill env    ${env}

Before test giao dien
    open browser    ${WEBSITE_URL}    Chrome
    Maximize Browser Window
    sleep    2s

Before test giao dien kiotviet
    ${chrome options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Call Method    ${chrome options}    add_argument    --headless
    Call Method    ${chrome options}    add_argument    --window-size\=1920,1080
    Call Method    ${chrome options}    add_argument    --start-maximized
    open browser    ${WEBSITE_URL}    Chrome    options=${chrome options}
    sleep    2s

After test giao dien
    Close browser

Before test giao dien mobile
    Open Browser    ${WEBSITE_URL}    gc
    Set Window Size    375    812
    Reload Page
    Sleep    1s
