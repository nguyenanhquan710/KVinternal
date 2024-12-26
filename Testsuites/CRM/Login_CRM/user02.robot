*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Test Setup        Before test giao dien CRM
Library           SeleniumLibrary    #Test Teardown    After test giao dien CRM
Library           RequestsLibrary
Library           Process
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action2.robot
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          ../../../Config/EnvCRM/envi_crm.robot

*** Test Cases ***
Dang nhap vao kvcrm
    [Documentation]    đăng nhập live với email, pass của email, passphrase của authen và đường dẫn vào thư mục authen
    [Tags]    CRM    golive
    Dang nhap live    kms_kvcrm_test_02@kiotviet.com    Kiotviet@134!    Kiotviet@125!    Sale
    Page Should Contain Element    ${module_lead}
    # Close window
    Click module lead    1
    Click module contact    1
    Click module opt    1
    Close browser
