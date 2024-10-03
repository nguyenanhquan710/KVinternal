*** Settings ***
Suite Setup    Init test environment CRM    ${env}
Test setup    Before test giao dien CRM
Library    SeleniumLibrary    #Test Teardown    After test giao dien CRM
Resource    ${EXECDIR}/Config/EnvCRM/envi_crm.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action2.robot
Library     RequestsLibrary
Library     Process
*** Test Cases ***
Dang nhap vao kvcrm
    Dang nhap live    kms_kvcrm_test_05@kiotviet.com    Kiotviet@123    Kiotviet@123    U5
    Page Should Contain Element    ${module_lead}
    # Close window
    Click module lead    3
    Click module contact    2
    Click module opt    1
    Close browser
