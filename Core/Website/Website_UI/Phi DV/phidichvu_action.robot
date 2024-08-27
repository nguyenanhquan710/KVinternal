*** Settings ***
Resource          phidichvu_page.robot
Library           StringFormat
Library           JSONLibrary
Resource          ../../../Share/computation.robot
Resource          ../../../Share/list_dictionary.robot
Resource    ../../../Share/sikuli.robot

*** Keywords ***
Click vào ngành hàng
    [Arguments]    ${category_name}
    ${box_nganhhang}    Format string    ${box_category}    ${category_name}
    ${box_nganhhang}    String. Format string    ${box_category}    ${category_name}
    Mouse over    ${box_nganhhang}
    Click to element    ${box_nganhhang}

Click vao menu item phi dich vu
    Mouse over    ${menu_item_phidv}
    Click to element    ${menu_item_phidv}
    sleep    3s

Price title ${category_name} la "${value}"
    Wait until element is visible    ${lbl_pricetitle_category}    10s
    ${price_title}    SeleniumLibrary.Get Text    ${lbl_pricetitle_category}
    should be equal    ${price_title}    ${value}
    log    ${value}

Validate mo ta chi tiet goi ho tro
    [Arguments]    ${value}
    Wait until element is visible    ${lbl_desc_detail_goihotro}    3s
    ${text_list}    Get Text elements    ${lbl_desc_detail_goihotro}
    Should be equal    ${text_list}    ${value}

Validate gia goi ho tro
    [Arguments]    ${package_price}
    ${get_price}    Get Price    ${lbl_package_price_goihotro}
    Should be equal    ${get_price}    ${package_price}

Validate danh sach tinh nang goi ho tro
    [Arguments]    ${data_feature_set}
    sleep    3s
    Execute javascript    window.scrollTo(0,1500)
    Wait until element is visible    ${lbl_desc_detail_goihotro}    3s
    sleep    3s
    ${package_title_list}    Get Text elements    ${package_title_goihotro}
    ${data_package_feature_list}    Lay danh sach tinh nang goi from data set    ${data_feature_set}
    Should be equal    ${package_title_list}    ${data_package_feature_list}
    ${result}=    Create list
    FOR    ${package_title_list}    IN    @{package_title_list}
        ${package_feature_list}=    Format String    ${package_feature_goihotro}    ${package_title_list}
        ${package_feature_list}=    String.Format String   ${package_feature_goihotro}    ${package_title_list}
    ${package_feature_list}=    String.Format String   ${package_feature_goihotro}    ${package_title_list}
        ${package_feature}    Get Text elements    ${package_feature_list}
        Append to list    ${result}    ${package_feature}
        ${data_feature}    Lay chi tiet tinh nang goi from data set    ${data_feature_set}    ${package_title_list}
        Should be equal    ${data_feature}    ${package_feature}
    END

Lay chi tiet tinh nang goi from data set
    [Arguments]    ${data}    ${feature}
    ${json_path}    String. Format String    $.'{0}'    ${feature}
    ${content}    Get value from data set    ${data}    ${json_path}
    Return from keyword    ${content}

Lay danh sach tinh nang goi from data set
    [Arguments]    ${input_data}
    ${json}    set variable    ${input_data}
    ${data}    Evaluate    json.loads('''${json}''')
    &{extracted_values_dict}    Create Dictionary
    FOR    ${eth}    IN    @{data}
        ${crc_errs}    Set Variable    ${data}[${eth}]
        Set To Dictionary    ${extracted_values_dict}    ${eth}=${crc_errs}
    END
    log to console    ${extracted_values_dict}
    ${keys}    Get dictionary keys    ${extracted_values_dict}    sort_keys=False
    Return from keyword    ${keys}

Validate gia goi chuyen nghiep
    [Arguments]    ${package_price}
    ${get_price}    Get Price    ${lbl_package_price_goicn}
    Should be equal    ${get_price}    ${package_price}

Validate mo ta chi tiet goi chuyen nghiep 
    [Arguments]    ${value}
    Wait until element is visible    ${lbl_desc_detail_goihotro}    3s
    ${text_list}    Get Text elements    ${lbl_desc_detail_goicn}
    Should be equal    ${text_list}    ${value}

Validate gia goi cao cap
    [Arguments]    ${package_price}
    ${get_price}    Get Price    ${lbl_package_price_goicaocap}
    Should be equal    ${get_price}    ${package_price}

Validate mo ta chi tiet goi cao cap
    [Arguments]     ${value}
    Wait until element is visible    ${lbl_desc_detail_goicaocap}
    ${text_list}     Get Text elements    ${lbl_desc_detail_goicaocap}
    Should be equal     ${text_list}     ${value}

Validate tinh nang chi tiet goi chuyen nghiep cao cap   
    [Arguments]    ${data_feature_set}
    sleep    3s
    Execute javascript    window.scrollTo(0,1500)
    Wait until element is visible    ${lbl_desc_detail_goicaocap}    3s
    sleep    3s
    ${package_title_list}    Get Text elements    ${package_title _goicaocap}
    ${data_package_feature_list}    Lay danh sach tinh nang goi from data set    ${data_feature_set}
    Should be equal    ${package_title_list}    ${data_package_feature_list}
    ${result}=    Create list
    FOR    ${package_title_list}    IN    @{package_title_list}
    ${package_feature_list}=    String.Format String   ${package_feature_caocap}     ${package_title_list}
        log    ${package_feature_list}
        ${package_feature}    Get Text elements    ${package_feature_list}
        log    ${package_feature}
        Append to list    ${result}    ${package_feature}
        ${data_feature}    Lay chi tiet tinh nang goi from data set    ${data_feature_set}    ${package_title_list}
        log      ${data_feature}
        log    ${package_feature}
        Should be equal    ${data_feature}    ${package_feature}
    END