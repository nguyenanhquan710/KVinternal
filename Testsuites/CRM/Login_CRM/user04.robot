*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Test Setup        Before test giao dien CRM
Library           SeleniumLibrary    #Test Teardown    After test giao dien CRM
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action2.robot
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          ../../../Config/EnvCRM/envi_crm.robot
Library           RequestsLibrary
Library           Process

*** Test Cases ***
Dang nhap vao kvcrm
    Dang nhap live    kms_kvcrm_test_04@kiotviet.com    Kiotviet@@1234!    Kiotviet@1234    SM
    Page Should Contain Element    ${module_lead}
    # Close window
    Click module lead    10
    Click module contact    10
    Click module opt    10
    Close browser
