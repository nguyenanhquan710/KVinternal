*** Settings ***
Suite Setup       Init test environment    ${env}
Library           RequestsLibrary
Library           SeleniumLibrary
Library           Collections
Library           OperatingSystem
Resource          ../../Core/Website/Website_API/api_access.robot
Resource          ../../Config/EnvWebsite/envi.robot
Resource          ../../Core/Website/Website_API/api_phidv.robot
Resource          ../../Core/Share/list_dictionary.robot
Resource          ../../Core/Website/Website_UI/Phi DV/phidichvu_action.robot
Resource          ../../Core/Website/Website_UI/Phi DV/phidichvu_data.robot
Resource          ../../Core/Website/Website_UI/Phi DV/phidichvu_page.robot

*** Test Cases ***
Thoitrang_api
    [Tags]    golive
    [Template]    Validate trang phi dich vu dung api
    ${endpoint_thoitrang}    Thời trang    ${des_detail_goihotro_thoitrang}    200000    ${des_feature_detail_goihotro_thoitrang}

DienthoaiDienmay_api
    [Tags]    golive
    [Template]    Validate trang phi dich vu dung api
    ${endpoint_dientudienmay}    Điện thoại & Điện máy    ${des_detail_goihotro_dienthoaidienmay}    200000    ${des_feature_detail_goihotro_dienthoaidienmay}

add time to date
    ${menhgia}    Divide    200000    100000
    ${menhgia_int}    Convert to integer    ${menhgia}
    ${menhgia_st}    Convert to string    ${menhgia_int}
    ${menhgia_voucher}    Format String    {0}k    ${menhgia_st}

*** Keywords ***
Validate trang phi dich vu dung api
    [Arguments]    ${endpoint}    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}
    Validate ten nganh hang bang api    ${category_name}    ${endpoint}
    Validate gia goi ho tro bang api    ${package_price_goihotro}    ${endpoint}
    Validate mo ta chi tiet goi ho tro bang api    ${desc_detail_goihotro}    ${endpoint}
    Validate danh sach tinh nang goi ho tro bang api    ${desc_feature_goihotro}    ${endpoint}
