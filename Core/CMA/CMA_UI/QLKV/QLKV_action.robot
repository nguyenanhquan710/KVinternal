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

Cap nhat goi ve
    [Arguments]    ${package_name}
    Sleep    2s
    Click to element    ${ddl_contracttype}
    Sleep    2s
    ${ddl_contract_goidungthu}    Format String    ${ddl_item_contracttype}    ${package_name}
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
    Cap nhat goi ve    Gói dùng thử
    Close Browser

Reset goi ve dung thu tren qlkv va cho
    [Arguments]    ${retailer_id}
    Reset goi ve dung thu tren qlkv    ${retailer_id}
    Sleep    15s

Reset goi ve chuyen nghiep tren qlkv
    [Arguments]    ${retailer_id}
    Dang nhap vao QLKV
    Vao chi tiet retailer    ${retailer_id}
    Cap nhat goi ve    Gói nâng cao

Reset goi ve chuyen nghiep tren qlkv va cho
    [Arguments]    ${retailer_id}
    Reset goi ve chuyen nghiep tren qlkv    ${retailer_id}
    Sleep    15s
    Close browser

Reset goi ve ho tro tren qlkv
    [Arguments]    ${retailer_id}
    Dang nhap vao QLKV
    Vao chi tiet retailer    ${retailer_id}
    Cap nhat goi ve    Gói cơ bản

Reset goi ve ho tro tren qlkv va cho
    [Arguments]    ${retailer_id}
    Reset goi ve ho tro tren qlkv    ${retailer_id}
    Sleep    15s
    Close Browser

Reset goi ve cao cap tren qlkv
    [Arguments]    ${retailer_id}
    Dang nhap vao QLKV
    Vao chi tiet retailer    ${retailer_id}
    Cap nhat goi ve    Gói cao cấp

Reset goi ve cao cap tren qlkv va cho
    [Arguments]    ${retailer_id}
    Reset goi ve cao cap tren qlkv    ${retailer_id}
    Sleep    15s
    Close Browser
