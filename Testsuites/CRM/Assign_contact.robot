*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Suite Teardown    After test giao dien CRM
Test Setup        Before test giao dien CRM
Library           SeleniumLibrary
Resource          ../../Core/CRM/CRM_UI/Asign_KVCRN/Asign_variable.robot
Resource          ../../Config/EnvCRM/envi_crm.robot
Resource          ../../Core/CRM/CRM_UI/Asign_KVCRN/Assign_key.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot

*** Test Cases ***
Assign contact
    Dang nhap live    kms_kvcrm_test_05@kiotviet.com    Kiotviet@123    Kiotviet@123    U5
    Neu hien popup contact sap thu hoi thi dong lai
    Page Should Contain Element    ${module_contact}
    click element    ${module_contact}
    Changes assign contact    Lê Thị May - Tester

Relatetab Contact
    ${username_sale}    ${password_sale}    ${passphrase_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    Dang nhap thanh cong    ${username_sale}    ${password_sale}    ${passphrase_sale}    Sale
    Page Should Contain Element    ${module_contact}
    Click element    ${module_contact}
    Page Should Contain Element    ${ban_ghi_dau_contact}
    Chi tiet contact
    Sleep    5s

*** Keywords ***
Chi tiet contact
    Click element    ${ban_ghi_dau_contact}
    Sleep    5s
    Click element    ${relatetab_contactsummary}
    Sleep    5s
    Element Should Contain    ${summary_tenkh}    Họ & tên khách hàng
    Click element    ${relatetab_comment}
    Sleep    5s
    Element Should Contain    ${comment_lhp}    hoai add comment
    Click element    ${relatetab_update}
    Sleep    10s
    Element Should Contain    ${Update_tg}    Thời gian
    Click element    ${relatetab_opportunities}
    Sleep    10s
    Element Should Contain    ${Opt_ch}    Cơ hội
    Click element    ${relatetab_activities}
    Sleep    5s
    Element Should Contain    ${act_tmcv}    Tạo mới công việc
    Click element    ${relatetab_ticket}
    Sleep    5s
    Element Should Contain    ${tk_loaitk}    Loại ticket
    Click element    ${relatetab_document}
    Sleep    5s
    Element Should Contain    ${doc_tenfd}    Tên Folder
    Click element    ${relatetab_lead}
    Sleep    5s
    Element Should Contain    ${lead_retailerid}    Retailer ID
    Click element    ${relatetab_call}
    Sleep    30s
    Element Should Contain    ${cl_tlcg}    Thời lượng cuộc gọi
    Click element    ${relatetab_cskh}
    Sleep    15s
    Element Should Contain    ${cskh_nhtl}    Ngày hỗ trợ lại (nếu có)
    Click element    ${relatetab_softpos}
    Sleep    5s
    Element Should Contain    ${sp_ttkh}    Tình trạng kích hoạt
    Click element    ${relatetab_phone}
    Sleep    5s
    Element Should Contain    ${phone_sdta}    Số điện thoại
