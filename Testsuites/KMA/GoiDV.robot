*** Settings ***
Suite Teardown    SeleniumLibrary.Close all browsers
Library           SeleniumLibrary
Resource          ../../Core/CMA/CMA_API/api_acess_cma.robot
Resource          ../../Config/EnvCMA/envi_cma.robot
Library           StringFormat
Resource          ../../Core/CMA/CMA_API/api_package_cma.robot
Resource          ../../Core/CMA/CMA_UI/QLKV/QLKV_action.robot
Resource          ../../Core/CMA/CMA_UI/Dang_nhap_CMA/dangnhapcma_action.robot
Resource          ../../Core/CMA/CMA_UI/KMA_Management/kma_management_action.robot

*** Test Cases ***
MuaGoiDVHT
    [Template]    Mua moi goi dv ho tro
    kmaautotest    2412000

MuaGoiDVCN
    [Template]    Mua moi goi dv chuyen nghiep
    kmaautotest    3240000

MuaGoiDVCC
    [Template]    Mua moi goi dv cao cap
    kmaautotest    5880000

*** Keywords ***
Mua moi Goi DV ho tro
    [Arguments]    ${retailer_code}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi ho tro    ${retailer_id}    1
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Golive123    GÓI HỖ TRỢ
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Mua moi Goi DV chuyen nghiep
    [Arguments]    ${retailer_code}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi chuyen nghiep    ${retailer_id}    1
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Golive123    GÓI CHUYÊN NGHIỆP
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Mua moi goi DV cao cap
    [Arguments]    ${retailer_code}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    ${order_id}    ${ref_id}    Post create new usecase goi ho tro    ${retailer_id}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi cao cap    ${retailer_id}    1
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Golive123    GÓI CAO CẤP
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}
