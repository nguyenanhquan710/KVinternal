*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien    # Suite Setup    Init test environment    live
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

*** Test Cases ***    category_name               goihotro_des_detail                        package_price    goihotro_package_des                               goicn_package_price    goicn_des_detail                        goicaocap_package_price    goicaocap_des_detail                        goicaocap_feture_detail
Thoitrang             [Tags]                      golive
                      [Template]                  Validate trang phi dich vu
                      Thời trang                  ${des_detail_goihotro_thoitrang}           200000           ${des_feature_detail_goihotro_thoitrang}           290000                 ${des_detail_goicn_thoitrang}           490000                     ${des_detail_goicaocap_thoitrang}           ${des_feature_detail_goicaocap_retail}

DienthoaiDienmay      [Tags]                      golive
                      [Template]                  Validate trang phi dich vu
                      Điện thoại & Điện máy       ${des_detail_goihotro_dienthoaidienmay}    200000           ${des_feature_detail_goihotro_dienthoaidienmay}    290000                 ${des_detail_goicn_dienthoaidienmay}    490000                     ${des_detail_goicaocap_dienthoaidienmay}    ${des_feature_detail_goicaocap_retail}

Nhahang               [Tags]                      golive
                      [Template]                  Validate trang phi dich vu fnb
                      Nhà hàng                    ${des_detail_goihotro_nhahang}             200000           ${des_feature_detail_goihotro_nhahang}             290000                 ${des_detail_goicn_nhahang}             420000                     ${des_detail_goicaocap_nhahang}             ${des_feature_detail_goicaocap_fnb}

BeatyspaMassage       [Tags]                      golive
                      [Template]                  Validate trang phi dich vu salon
                      Beauty Spa & Massage        ${des_detail_goihotro_beautyspa}           200000           ${des_feature_detail_goihotro_beautyspa}           290000                 ${des_detail_goicn_beautyspa}           490000                     ${des_detail_goicaocap_beautyspa}           ${des_feature_detail_goicaocap_salon}

HomestayVillaResort
                      [Tags]                      golive
                      [Template]                  Validate trang phi dich vu hotel
                      Homestay & Villa, Resort    ${des_detail_goihotro_homestayvilla}       200000           ${des_feature_detail_goihotro_homestayvilla}       290000                 ${des_detail_goicn_homestayvilla}       490000                     ${des_detail_goicaocap_homestayvilla}       ${des_feature_detail_goicaocap_hotel}

*** Keywords ***
Validate trang phi dich vu
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}    ${package_price_goicaocap}    ${des_detail_goicaocap}    ${des_feature_detail_goicaocap_retail}
    Click vao menu item phi dich vu
    Click vào ngành hàng    ${category_name}
    Price title ${category_name} la "Bảng phí dịch vụ ngành ${category_name}"
    #Validate gói hỗ trợ
    Validate gia goi ho tro    ${package_price_goihotro}
    Validate mo ta chi tiet goi ho tro    ${desc_detail_goihotro}
    #Gói chuyên nghiệp
    Validate gia goi chuyen nghiep    ${package_price_goicn}
    Validate mo ta chi tiet goi chuyen nghiep    ${desc_detail_goicn}
    #Gói cao cấp
    Validate gia goi cao cap    ${package_price_goicaocap}
    Validate mo ta chi tiet goi cao cap    ${des_detail_goicaocap}
    Validate danh sach tinh nang goi ho tro    ${desc_feature_goihotro}
    Validate tinh nang chi tiet goi chuyen nghiep cao cap    ${des_feature_detail_goicaocap_retail}

Validate trang phi dich vu fnb
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}    ${package_price_goicaocap}    ${des_detail_goicaocap}    ${des_feature_detail_goicaocap_fnb}
    Click vao menu item phi dich vu
    Click vào ngành hàng    ${category_name}
    Price title ${category_name} la "Bảng phí dịch vụ ngành ${category_name}"
    #Validate gói hỗ trợ
    Validate gia goi ho tro    ${package_price_goihotro}
    Validate mo ta chi tiet goi ho tro    ${desc_detail_goihotro}
    #Gói chuyên nghiệp
    Validate gia goi chuyen nghiep    ${package_price_goicn}
    Validate mo ta chi tiet goi chuyen nghiep    ${desc_detail_goicn}
    #Gói cao cấp
    Validate gia goi cao cap    ${package_price_goicaocap}
    Validate mo ta chi tiet goi cao cap    ${des_detail_goicaocap}
    Validate danh sach tinh nang goi ho tro    ${desc_feature_goihotro}
    Validate tinh nang chi tiet goi chuyen nghiep cao cap    ${des_feature_detail_goicaocap_fnb}

Validate trang phi dich vu salon
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}    ${package_price_goicaocap}    ${des_detail_goicaocap}    ${des_feature_detail_goicaocap_salon}
    Click vao menu item phi dich vu
    Click vào ngành hàng    ${category_name}
    Price title ${category_name} la "Bảng phí dịch vụ ngành ${category_name}"
    #Validate gói hỗ trợ
    Validate gia goi ho tro    ${package_price_goihotro}
    Validate mo ta chi tiet goi ho tro    ${desc_detail_goihotro}
    #Gói chuyên nghiệp
    Validate gia goi chuyen nghiep    ${package_price_goicn}
    Validate mo ta chi tiet goi chuyen nghiep    ${desc_detail_goicn}
    #Gói cao cấp
    Validate gia goi cao cap    ${package_price_goicaocap}
    Validate mo ta chi tiet goi cao cap    ${des_detail_goicaocap}
    Validate danh sach tinh nang goi ho tro    ${desc_feature_goihotro}
    Validate tinh nang chi tiet goi chuyen nghiep cao cap    ${des_feature_detail_goicaocap_salon}

Validate trang phi dich vu hotel
    [Arguments]    ${category_name}    ${desc_detail_goihotro}    ${package_price_goihotro}    ${desc_feature_goihotro}    ${package_price_goicn}    ${desc_detail_goicn}    ${package_price_goicaocap}    ${des_detail_goicaocap}    ${des_feature_detail_goicaocap_hotel}
    Click vao menu item phi dich vu
    Click vào ngành hàng    ${category_name}
    Price title ${category_name} la "Bảng phí dịch vụ ngành ${category_name}"
    #Validate gói hỗ trợ
    Validate gia goi ho tro    ${package_price_goihotro}
    Validate mo ta chi tiet goi ho tro    ${desc_detail_goihotro}
    #Gói chuyên nghiệp
    Validate gia goi chuyen nghiep    ${package_price_goicn}
    Validate mo ta chi tiet goi chuyen nghiep    ${desc_detail_goicn}
    #Gói cao cấp
    Validate gia goi cao cap    ${package_price_goicaocap}
    Validate mo ta chi tiet goi cao cap    ${des_detail_goicaocap}
    Validate danh sach tinh nang goi ho tro    ${desc_feature_goihotro}
    Validate tinh nang chi tiet goi chuyen nghiep cao cap    ${des_feature_detail_goicaocap_hotel}
