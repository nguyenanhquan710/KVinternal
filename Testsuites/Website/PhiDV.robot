*** Settings ***
Suite Setup       Init test environment    ${env}
# Suite Setup       Init test environment    live
Test Setup        Before test giao dien
Test Teardown     After test giao dien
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

*** Test Cases ***    category_name            goihotro_des_detail                        package_price    goihotro_package_des                               goicn_package_price    goicn_des_detail
*** Test Cases ***    category_name            goihotro_des_detail                        package_price    goihotro_package_des                               goicn_package_price    goicn_des_detail                    goicaocap_package_price    goicaocap_des_detail
*** Test Cases ***    category_name            goihotro_des_detail                        package_price    goihotro_package_des                               goicn_package_price    goicn_des_detail                    goicaocap_package_price    goicaocap_des_detail     goicaocap_feture_detail
Thoi trang            [Tags]                   golive
                      [Template]               Validate trang phi dich vu
                      Thời trang               ${des_detail_goihotro_thoitrang}           200000           ${des_feature_detail_goihotro_thoitrang}           270000                 ${des_detail_goicn_thoitrang}
                      Thời trang               ${des_detail_goihotro_thoitrang}           200000           ${des_feature_detail_goihotro_thoitrang}           270000                 ${des_detail_goicn_thoitrang}           490000          ${des_detail_goicaocap_thoitrang}       
                      Thời trang               ${des_detail_goihotro_thoitrang}           200000           ${des_feature_detail_goihotro_thoitrang}           270000                 ${des_detail_goicn_thoitrang}           490000          ${des_detail_goicaocap_thoitrang}       ${des_feature_detail_goicaocap_thoitrang}

Dien thoai & Dien may
                      [Tags]                   golive
                      [Template]               Validate trang phi dich vu
                      Điện thoại & Điện máy    ${des_detail_goihotro_dienthoaidienmay}    200000           ${des_feature_detail_goihotro_dienthoaidienmay}

*** Keywords ***
Validate trang phi dich vu
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}     ${package_price_goicaocap}     ${des_detail_goicaocap}     
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}     ${package_price_goicaocap}     ${des_detail_goicaocap}     ${des_feature_detail_goicaocap_thoitrang}
    Click vao menu item phi dich vu
    Click vào ngành hàng    ${category_name}
    Price title ${category_name} la "Bảng phí dịch vụ ngành ${category_name}"
    #Validate gói hỗ trợ
    Validate gia goi ho tro    ${package_price_goihotro}
    Validate mo ta chi tiet goi ho tro    ${desc_detail_goihotro}
    #Gói chuyên nghiệp
    Validate gia goi chuyen nghiep    ${package_price_goicn}
    Validate mo ta chi tiet goi chuyen nghiep    ${desc_detail_goicn}
    # Validate gia goi cao cap
    # Validate mo ta chi tiet goi cao cap
    #Gói cao cấp
    Validate gia goi cao cap    ${package_price_goicaocap}
    Validate mo ta chi tiet goi cao cap    ${des_detail_goicaocap}
    Validate danh sach tinh nang goi ho tro    ${desc_feature_goihotro}
    Validate tinh nang chi tiet goi chuyen nghiep cao cap      ${des_feature_detail_goicaocap_thoitrang}
 
