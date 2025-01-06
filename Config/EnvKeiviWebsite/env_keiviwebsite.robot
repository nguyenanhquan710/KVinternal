*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
fill env keivi website
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_KEIVIWEBSITE_URL}    Create Dictionary    staging=https://web-keivi-stg.kvip.fun/     live=https://www.keivi.com/    dev=https://web-keivi-dev.kvip.fun/
    ${KEIVIWEBSITE_URL}    Get From Dictionary    ${DICT_KEIVIWEBSITE_URL}    ${env}
    Set Global Variable    \${KEIVIWEBSITE_URL}    ${KEIVIWEBSITE_URL}

Init test environment keivi website
    [Arguments]    ${env}
    Fill env keivi website    ${env}

Before test giao dien keivi website
    open browser    ${KEIVIWEBSITE_URL}    Chrome
    Maximize Browser Window
    sleep    2s

After test giao dien keivi website
    Close browser
