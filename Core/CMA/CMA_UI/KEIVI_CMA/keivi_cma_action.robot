*** Settings ***
Library           SeleniumLibrary
Library           StringFormat
Library           String
Resource          ../../../Share/computation.robot
Resource          ../Dang_nhap_CMA/dangnhapcma_action.robot
Resource          ../../../Share/javascript.robot
Resource          ../QLKV/QLKV_action.robot
Library           DateTime
Resource          keivi_cma_page.robot
Resource          paypal_action.robot

*** Keywords ***
Vao trang goi dich vu keivi cma
    [Arguments]    ${retailer_code}
    ${url}    StringFormat.Format String    ${KEIVI_CMA_URL}#/KmaManagement#home    ${retailer_code}
    Go to    ${url}
    sleep    5s
