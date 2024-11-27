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
    [Tags]    KMA
    [Template]    Mua moi goi dv ho tro
    kmaautotest    1    2412000

MuaGoiDVCN
    [Tags]    KMA
    [Template]    Mua moi goi dv chuyen nghiep
    kmaautotest    2    6480000

MuaGoiDVCC
    [Tags]    KMA
    [Template]    Mua moi goi dv cao cap
    kmaautotest    3    17640000

GiahanGoiDVCN
    [Tags]    KMA
    [Template]    Gia han Goi DV chuyen nghiep
    kmaautotest    2    2    6480000

GiahanGoiDVHT
    [Tags]    KMA
    [Template]    Gia han Goi DV ho tro
    kmaautotest    1    0    2412000

GiahanGoiDVCC
    [Tags]    KMA
    [Template]    Gia han Goi DV cao cap
    kmaautotest    5    9    29400000

MuaGoiDV
    [Template]    MuaGoiDV
    kmaautotest    1    2412000

NaptienTT
    [Tags]    KMA
    [Template]    Nap tien thanh toan
    kmaautotest    20000

NanggoiChuyenNghiep
    [Template]    Nang goi co ban len chuyen nghiep
    kmaautotest    5    6    29400000
Nanggoicaocap
    [Template]    Nang goi chuyen nghiep len cao cap
    kmaautotest    3     6    17640000
Nanggoicobanlencaocap
    [Template]   Nang goi co ban len cao cap
    kmaautotest    5     12     29400000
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
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve ho tro tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la ho tro    ${retailer_id}
    ${order_id}    ${ref_id}    Post create renew usecase goi ho tro    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi gia han goi cn cao cap tren kma    ${retailer_code}    admin    Kiotviet123456    GÓI HỖ TRỢ    ${year_mua}    ${month_km}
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

MuaGoiDV
    [Arguments]    ${retailer_code}    ${year_mua}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Kiem tra goi dang la dung thu    ${retailer_id}
    ${order_id}    ${ref_id}    Post create new usecase goi ho tro    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}

Nap tien thanh toan
    [Arguments]    ${retailer_code}    ${sotien_nap}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    ${sodubandau}    Get so du vi
    ${order_id}    ${ref_id}    Post create topup usecase nap tien    ${sotien_nap}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${sotien_nap}
    Validate thong tin sau khi nap tien    ${retailer_code}    admin    Kiotviet123456    ${sodubandau}    ${sotien_nap}
    Close Browser

Nang goi co ban len chuyen nghiep
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve ho tro tren QLKV va cho    ${retailer_id}
    Kiem tra goi dang la ho tro    ${retailer_id}
    ${order_id}    ${ref_id}    Post create upgrade goi chuyen nghiep    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi gia han goi cn cao cap tren kma    ${retailer_code}    admin    Kiotviet123456    GÓI CHUYÊN NGHIỆP    ${year_mua}    ${month_km}
    Close Browser
     #[Teardown]    Reset goi ve ho tro tren qlkv    ${retailer_id}
Nang goi chuyen nghiep len cao cap
    [Arguments]    ${retailer_code}    ${year_mua}    ${month_km}    ${amount}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    Reset goi ve chuyen nghiep tren qlkv va cho   ${retailer_id}
    Kiem tra goi dang la chuyen nghiep    ${retailer_id}
    ${order_id}    ${ref_id}    Post create upgrade goi cao cap    ${retailer_id}    ${year_mua}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}    ${amount}
    Validate thong tin sau khi nang goi cao cap tren KMA     ${retailer_code}    admin    Kiotviet123456    GÓI CAO CẤP    ${year_mua}    ${month_km}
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