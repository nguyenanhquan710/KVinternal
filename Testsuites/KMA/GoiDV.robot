*** Settings ***
Suite Teardown    SeleniumLibrary.Close all Browsers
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
    kmaautotest

*** Keywords ***
Mua moi Goi DV ho tro
    [Arguments]    ${retailer_code}
    Fill env CMA    ${env}
    Init test CMA environment    ${retailer_code}
    ${retailer_id}    Get RetailerID    ${retailer_code}
    ${order_id}    ${ref_id}    Post create new usecase goi ho tro    ${retailer_id}
    ${kf_request_id}    ${bank_transfer_content}    post continue payment    ${order_id}
    Post thanh toan webhook    ${order_id}    ${retailer_id}    ${kf_request_id}    ${bank_transfer_content}
    Validate ten goi tren KMA    ${retailer_code}    admin    Golive123    GÓI HỖ TRỢ
    [Teardown]    Reset goi ve dung thu tren qlkv    ${retailer_id}
