*** Settings ***
Library           SeleniumLibrary
Resource          QLKV_page.robot
Resource          ../../../Share/computation.robot
Resource          ../../../CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          ../../../Share/javascript.robot

*** Keywords ***
Dang nhap vao QLKV
    Open browser    ${QLKV_URL}    Chrome
    Maximize Browser Window
    Wait until element is visible    ${txt_username_qlkv}    10s
    SeleniumLibrary.Input text    ${txt_username_qlkv}    admin@kiotviet.com
    SeleniumLibrary.Input text    ${txt_password_qlkv}    123456
    Click to element    ${btn_submit_qlkv}

Vao chi tiet retailer
    [Arguments]    ${retailer_id}
    ${url}    Set variable    ${QLKV_URL}/#/retailers/${retailer_id}
    Go to    ${url}

Cap nhat goi ve dung thu
    Click to element    ${ddl_contracttype}
    ${ddl_contract_goidungthu}    Format String    ${ddl_item_contracttype}    Gói dùng thử
    Click to element    ${ddl_contract_goidungthu}
    ${expire_time}    Lay thoi gian expire
    SeleniumLibrary.Input text    ${dtp_expires_on_qlkv}    ${expire_time}
    Click to element    //span[contains(text(),'Expires on')]
    Scroll element into view    ${btn_update_qlkv}
    Click to element    ${btn_update_qlkv}
    Sleep    5s

Lay thoi gian expire
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time_get}    Convert date    ${time}    result_format=%d/%m/%Y
    Return from keyword    ${time_get}

Reset goi ve dung thu tren qlkv
    [Arguments]    ${retailer_id}
    Dang nhap vao QLKV
    Vao chi tiet retailer    ${retailer_id}
    Cap nhat goi ve dung thu
    Close Browser
    #Close Browser
