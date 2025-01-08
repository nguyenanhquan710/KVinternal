*** Settings ***
Suite Teardown    SeleniumLibrary.Close all browsers
Library           SeleniumLibrary
Resource          ../../Core/CMA/CMA_API/api_acess_cma.robot
Resource          ../../Config/EnvCMA/envi_cma.robot
Library           StringFormat
Resource          ../../Core/CMA/CMA_UI/QLKV/QLKV_action.robot
Resource          ../../Core/CMA/CMA_UI/Dang_nhap_CMA/dangnhapcma_action.robot
Resource          ../../Core/CMA/CMA_UI/KMA_Management/kma_management_action.robot
Resource          ../../Core/CMA/CMA_UI/KEIVI_CMA/keivi_cma_action.robot

*** Test Cases ***
Test
    Fill env CMA    ${env}
    Init test CMA environment    stagingretail01keivi
    ${retailer_id}    Get RetailerID    stagingretail01keivi
    Dang nhap keivi cma    stagingretail01keivi    admin    Kiotviet123456
    Vao trang goi dich vu keivi cma    stagingretail01keivi
