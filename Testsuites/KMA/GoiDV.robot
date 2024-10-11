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

test date2
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time2}    Add Time To Date    ${time}    365 days
    FOR    ${i}    IN RANGE    0    3
        ${Year_previous}=    Convert Date    ${time2}    result_format=%Y
        ${Month_previous}=    Convert Date    ${time2}    result_format=%m
        ${Year_next}    Sum    ${Year_previous}    1
        ${Year}=    Set Variable If    ${Month_previous}<12    ${Year_previous}    ${Year_next}
        ${get_year}=    Convert to integer    ${Year}
        ${Month_next}    Sum    ${Month_previous}    1
        ${Month}=    Set Variable If    ${Month_previous}!=12    ${Month_next}    1
        ${get_month}    Convert to integer    ${Month}
        ${tupleContainingEndDate}=    Evaluate    calendar.monthrange(${get_year}, ${get_month})[1]
        ${Start Date}=    Add Time To Date    ${time2}    ${tupleContainingEndDate} days
        ${time_get}    Convert date    ${Start Date}    result_format=datetime
        Set global variable    ${time2}    ${time_get}
    END
    ${time_result}    Convert date    ${time_get}    result_format=%d/%m/%Y

test date
    [Setup]
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${year_mua}    Set variable    2
    ${month_km}    Set variable    4
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year_previous}    Sum    ${Year_bd}    ${year_mua}
    ${Year_next}    Sum    ${Year_previous}    1
    FOR    ${i}    IN RANGE    0    ${month_km}
        #${Year_hh}=    Convert Date    ${time}    result_format=%Y
        ${Month_previous}=    Convert Date    ${time}    result_format=%m
        ${get_month_previous}    Convert to integer    ${Month_previous}
        #${Year_next}    Sum    ${Year_previous}    1
        ${Year}=    Set Variable If    ${get_month_previous}<12    ${Year_previous}    ${Year_next}
        ${get_year}=    Convert to integer    ${Year}
        ${Month_next}    Sum    ${Month_previous}    1
        ${Month}=    Set Variable If    ${get_month_previous}!=12    ${Month_next}    1
        ${get_month}    Convert to integer    ${Month}
        ${tupleContainingEndDate}=    Evaluate    calendar.monthrange(${get_year}, ${get_month})[1]
        ${get_year_previous}=    Convert to integer    ${Year_previous}
        ${time2}    Set variable    ${get_year_previous}-${Month_previous}-${day} 00:00
        ${time2}    Convert date    ${time2}    result_format=datetime
        ${Start Date}=    Add Time To Date    ${time2}    ${tupleContainingEndDate} days
        ${time_get}    Convert date    ${Start Date}    result_format=datetime
        ${year_get}    Convert date    ${time_get}    result_format=%Y
        ${day_get}    Convert date    ${time_get}    result_format=%d
        ${time}    Set variable    ${time_get}
        ${Year_previous}    Set variable    ${year_get}
        ${Year_next}    Sum    ${Year_previous}    1
        ${day}    Set variable    ${day_get}
    END
    ${time_result}    Convert date    ${time_get}    result_format=%d/%m/%Y

test date 3
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${year_mua}    Set variable    2
    ${month_km}    Set variable    0
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year_previous}    Sum    ${Year_bd}    ${year_mua}
    ${Year_next}    Sum    ${Year_previous}    1
    FOR    ${i}    IN RANGE    0    ${month_km}
        ${Month_previous}=    Convert Date    ${time}    result_format=%m
        ${get_month_previous}    Convert to integer    ${Month_previous}
        ${Year}=    Set Variable If    ${get_month_previous}<12    ${Year_previous}    ${Year_next}
        ${get_year}=    Convert to integer    ${Year}
        ${Month_next}    Sum    ${Month_previous}    1
        ${get_month_next}    Convert to integer    ${Month_next}
        ${Month}=    Set Variable If    ${get_month_previous}!=12    ${get_month_next}    1
        ${get_month}=    Evaluate    '${Month}'.zfill(2)
        ${get_day}=    Evaluate    '${day}'.zfill(2)
        ${time2}    Set variable    ${get_year}-${get_month}-${day} 00:00
        ${time2}    Convert date    ${time2}    result_format=datetime
        ${year_get}    Convert date    ${time2}    result_format=%Y
        ${time}    Set variable    ${time2}
        ${Year_previous}    Set variable    ${year_get}
        ${Year_next}    Sum    ${Year_previous}    1
    END
    ${time_result}    Convert date    ${time2}    result_format=%d/%m/%Y

test date 4
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year}    Sum    ${Year_bd}    2
    ${Month}=    Convert Date    ${time}    result_format=%m
    ${get_month}=    Evaluate    '${Month}'.zfill(2)
    ${get_day}=    Evaluate    '${day}'.zfill(2)
    ${get_year}=    Convert to integer    ${Year}
    ${time2}    Set variable    ${get_year}-${get_month}-${day} 00:00
    ${time2}    Convert date    ${time2}
    ${time3}    Subtract Time From Date    ${time2}    1 day    result_format=%d/%m/%Y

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
