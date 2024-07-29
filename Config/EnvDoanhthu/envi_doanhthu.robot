*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
Fill env doanhthu
    [Arguments]    ${env}
    Log    ${env}
    ${DICT_DOANHTHU_URL}    Create Dictionary    staging=https://doanhthu-staging.kvpos.com/    live=https://doanhthu.kiotviet.vn    dev=1
    ${DOANHTHU_URL}    Get From Dictionary    ${DICT_DOANHTHU_URL}    ${env}
    Set Global Variable    \${DOANHTHU_URL}    ${DOANHTHU_URL}

Init test environment doanhthu
    [Arguments]    ${env}
    Fill env doanhthu    ${env}
