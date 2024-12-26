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
MuaGoiDVCC
    [Tags]    KMA    STG
    [Template]    Mua moi goi dv cao cap
    kmaautotest2    3    17640000

GiahanGoiDVCC
    [Tags]    KMA    STG
    [Template]    Gia han Goi DV cao cap
    kmaautotest2    5    9    29400000

Nanggoicaocap
    [Tags]    STG    KMA
    [Template]    Nang goi chuyen nghiep len cao cap
    kmaautotest2    3    6    17647000

Nanggoicobanlencaocap
    [Tags]    STG    KMA
    [Template]    Nang goi co ban len cao cap
    kmaautotest2    5    12    29410000

*** Keywords ***
Mua moi goi DV cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve dung thu tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}
    Close Browser
    #[Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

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
    #[Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}

Nang goi chuyen nghiep len cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve chuyen nghiep tren qlkv va cho    ${retailer_id}
    Kiem tra goi dang la chuyen nghiep    ${retailer_id}
    ${order_id}    ${ref_id}    Post create upgrade goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi nang goi cao cap tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}    ${month_km}
    Close Browser

Nang goi co ban len cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve ho tro tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la ho tro    ${retailer_id}
    ${order_id}    ${ref_id}    Post create upgrade goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi nang goi cao cap tren KMA    ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}    ${month_km}
    Close Browser
    # [Teardown]    Reset goi ve ho tro tren qlkv    ${retailer_id}
