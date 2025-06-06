*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Suite Teardown    After test giao dien CRM
Test Setup        Before test giao dien CRM
Library           SeleniumLibrary
Resource          ../../Core/CRM/CRM_UI/Asign_KVCRN/Asign_variable.robot
Resource          ../../Config/EnvCRM/envi_crm.robot
Resource          ../../Core/CRM/CRM_UI/Asign_KVCRN/Assign_key.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../Core/CRM/CRM_UI/Contact/contact_action.robot

*** Test Cases ***
Assign contact
    Dang nhap live    kms_kvcrm_test_05@kiotviet.com    Kiotviet@123    Kiotviet@123    U5
    Neu hien popup contact sap thu hoi thi dong lai
    Page Should Contain Element    ${module_contact}
    click element    ${module_contact}
    Changes assign contact    Lê Thị May - Tester

Check relatetab
    [Template]    Chi tiet contact
    test020620252

*** Keywords ***
Chi tiet contact
    [Arguments]    ${hoten_kh}
    ${username_sale}    ${password_sale}    ${passphrase_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    Dang nhap thanh cong    ${username_sale}    ${password_sale}    ${passphrase_sale}    Sale
    Page Should Contain Element    ${module_contact}
    Click element    ${module_contact}
    Wait until element is visible    ${input_hoten}    10s
    Tim kiem contact theo ho ten khach hang    ${hoten_kh}
    Wait until element is visible    ${relatetab_contactsummary}    10s
    Click element    ${relatetab_contactsummary}
    Wait until element is visible    ${summary_mail}    5s
    Element Should Contain    ${summary_mail}    0987478589@gmail.com
    Click element    ${relatetab_comment}
    Wait until element is visible    ${comment_lhp}    5s
    Element Should Contain    ${comment_lhp}    hoai add comment
    Click element    ${relatetab_update}
    Wait until element is visible    ${Update_text}    10s
    Element Should Contain    ${Update_text}    Email
    Click element    ${relatetab_opportunities}
    Wait until element is visible    ${Opt_tinhtrang}    10s
    Element Should Contain    ${Opt_tinhtrang}    Thành công
    Click element    ${relatetab_activities}
    Wait until element is visible    ${act_mota}    5s
    Element Should Contain    ${act_mota}    Mô tả của thu hoài
    Click element    ${relatetab_ticket}
    Wait until element is visible    ${tk_nxl}    5s
    Element Should Contain    ${tk_nxl}    Support Group
    Click element    ${relatetab_document}
    Wait until element is visible    ${doc_tenf}    5s
    Element Should Contain    ${doc_tenf}    Thuhoai test_Users
    Click element    ${relatetab_lead}
    Wait until element is visible    ${lead_retailerid}    5s
    Element Should Contain    ${lead_retailerid}    200005807
    Click element    ${relatetab_call}
    Wait until element is visible    ${cl_tlcg}    30s
    Element Should Contain    ${cl_tlcg}    Thời lượng cuộc gọi
    Click element    ${relatetab_cskh}
    Wait until element is visible    ${cskh_nhtl}    15s
    Element Should Contain    ${cskh_nhtl}    Ngày hỗ trợ lại (nếu có)
    Click element    ${relatetab_softpos}
    Wait until element is visible    ${sp_ttkh}    5s
    Element Should Contain    ${sp_ttkh}    Chờ kích hoạt
    Click element    ${relatetab_phone}
    Wait until element is visible    ${phone_sdta}    5s
    Element Should Contain    ${phone_sdta}    Số điện thoại
