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
    kmaautotest    1    2412000

MuaGoiDVCN
    [Template]    Mua moi goi dv chuyen nghiep
    kmaautotest    2    6480000

MuaGoiDVCC
    [Template]    Mua moi goi dv cao cap
    kmaautotest    3    17640000

GiahanGoiDVCN
    [Template]    Gia han Goi DV chuyen nghiep
    kmaautotest    2    2    6480000

GiahanGoiDVHT
    [Template]    Gia han Goi DV ho tro
    kmaautotest    1    2412000

GiahanGoiDVCC
    [Template]    Gia han Goi DV cao cap
    kmaautotest    5    9    29400000

*** Keywords ***
Mua moi Goi DV ho tro
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi ho tro    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI HỖ TRỢ    ${year_mua}
    Close browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Mua moi Goi DV chuyen nghiep
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi chuyen nghiep    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI CHUYÊN NGHIỆP    ${year_mua}
    Close Browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Mua moi goi DV cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}
    Close Browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Gia han Goi DV chuyen nghiep
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve chuyen nghiep tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la chuyen nghiep    ${retailer_id}
    ${order_id}    ${ref_id}    Post create renew usecase goi chuyen nghiep    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi gia han goi cn cao cap tren kma    ${retailer_code}    admin    Kiotviet123456    GÓI CHUYÊN NGHIỆP    ${year_mua}    ${month_km}
    Close Browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Gia han Goi DV ho tro
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve ho tro tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la ho tro    ${retailer_id}
    ${order_id}    ${ref_id}    Post create renew usecase goi ho tro    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi gia han goi tren kma    ${retailer_code}    admin    Kiotviet123456    GÓI HỖ TRỢ    ${year_mua}
    Close Browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Gia han Goi DV cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve cao cap tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la cao cap    ${retailer_id}
    ${order_id}    ${ref_id}    Post create renew usecase goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi gia han goi cn cao cap tren kma    ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}    ${month_km}
    Close Browser
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}
