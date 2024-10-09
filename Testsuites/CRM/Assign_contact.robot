*** Settings ***
Suite setup    Init test environment CRM    ${env}
Test setup     Before test giao dien CRM
Suite Teardown    After test giao dien CRM
Library    SeleniumLibrary
Resource    ${EXECDIR}/Config/EnvCRM/envi_crm.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Asign_KVCRN/Asign_variable.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Asign_KVCRN/Assign_key.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot

*** Test Cases ***
Assign contact
    Dang nhap live    kms_kvcrm_test_05@kiotviet.com    Kiotviet@123    Kiotviet@123    U5
    Neu hien popup contact sap thu hoi thi dong lai
    Page Should Contain Element    ${module_contact}
    click element    ${module_contact}
    Changes assign contact    Lê Thị May - Tester
