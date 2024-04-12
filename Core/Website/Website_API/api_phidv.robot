*** Settings ***
Resource          api_access.robot
Library           StringFormat
Library           Collections
Resource          ../../Share/computation.robot
Resource          ../Website_UI/Phi DV/phidichvu_data.robot
Resource          ../../Share/list_dictionary.robot
Resource          ../Website_UI/Phi DV/phidichvu_action.robot

*** Variables ***
${endpoint_thoitrang}    /industries/phan-mem-ban-hang-thoi-trang
${endpoint_dientudienmay}    /industries/dien-thoai-dien-may

*** Keywords ***
Get price goi ho tro from api
    [Arguments]    ${endpoint}
    ${price}    Get data from api    ${endpoint}    $.data.package_pricing[?(@.name=='Gói hỗ trợ')].price
    Return from keyword    ${price}

Get feature list goi ho tro from api
    [Arguments]    ${endpoint}
    ${feature_list}    Get data from api    ${endpoint}    $.data.package_pricing[?(@.name=='Gói hỗ trợ')].feature_list
    Return from keyword    ${feature_list}

Get category name from api
    [Arguments]    ${endpoint}
    ${price}    Get data from api    ${endpoint}    $.data.name
    Return from keyword    ${price}

Get package feature detail goi ho tro from api
    [Arguments]    ${endpoint}    ${feature}
    ${json_path}    Format String    $.data.package_features[?(@.name=='GÓI HỖ TRỢ')].list.'{0}'    ${feature}
    ${content}    Get data from api    ${endpoint}    ${json_path}
    Return from keyword    ${content}

Get package feature title list goi ho tro from api
    [Arguments]    ${endpoint}
    ${data}    Get data from api    ${endpoint}    $.data.package_features[?(@.name=='GÓI HỖ TRỢ')].list
    &{extracted_values_dict}    Create Dictionary
    FOR    ${eth}    IN    @{data}
        ${crc_errs}    Set Variable    ${data}[${eth}]
        Set To Dictionary    ${extracted_values_dict}    ${eth}=${crc_errs}
    END
    log to console    ${extracted_values_dict}
    ${keys}    Get dictionary keys    ${extracted_values_dict}    sort_keys=False
    Return from keyword    ${keys}

Validate ten nganh hang bang api
    [Arguments]    ${category_name}    ${endpoint}
    ${cat_name}    Get category name from api    ${endpoint}
    should be equal    ${cat_name}    ${category_name}

Validate gia goi ho tro bang api
    [Arguments]    ${price}    ${endpoint}
    ${package_price}    Get price goi ho tro from api    ${endpoint}
    ${get_price}    Get Price from string    ${package_price}
    Should be equal    ${get_price}    ${price}

Validate mo ta chi tiet goi ho tro bang api
    [Arguments]    ${feature_list}    ${endpoint}
    ${fea_list}    Get feature list goi ho tro from api    ${endpoint}
    Should be equal    ${fea_list}    ${feature_list}

Validate danh sach tinh nang goi ho tro bang api
    [Arguments]    ${data_feature_set}    ${endpoint}
    ${package_title_list}    Get package feature title list goi ho tro from api    ${endpoint}
    ${data_package_feature_list}    Lay danh sach tinh nang goi from data set    ${data_feature_set}
    Should be equal    ${package_title_list}    ${data_package_feature_list}
    ${result}=    Create list
    FOR    ${package_title_list}    IN    @{package_title_list}
        ${package_feature}    Get package feature detail goi ho tro from api    ${endpoint}    ${package_title_list}
        Append to list    ${result}    ${package_feature}
        ${data_feature}    Lay chi tiet tinh nang goi from data set    ${data_feature_set}    ${package_title_list}
        Should be equal    ${data_feature}    ${package_feature}
    END
