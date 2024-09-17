*** Settings ***
Library           SeleniumLibrary
Library           StringFormat
Resource          kma_management_page.robot
Library           String
Resource          ../../../Share/computation.robot
Resource          ../Dang_nhap_CMA/dangnhapcma_action.robot
Resource          ../../../Share/javascript.robot
Resource          ../../CMA_API/api_package_cma.robot
Resource          ../QLKV/QLKV_action.robot

*** Keywords ***
Vao trang goi dich vu kma
    [Arguments]    ${retailer_code}
    ${url}    StringFormat.Format String    ${CMA_URL}#/KmaManagement#home    ${retailer_code}
    Go to    ${url}
    sleep    5s

Validate thong tin SO kma
    [Arguments]    ${package_name}    ${thoihan}    ${discount}    ${giasaugiamgia}    ${giatruocgiamgia}
    Wait until element is visible    ${iframe_kma}    10s
    Select Frame    ${iframe_kma}
    FOR    ${i}    IN RANGE    6
        sleep    5s
        ${package_name_so}    StringFormat.Format String    ${package_name_cma_retail}    ${package_name}
        ${status}    Run keyword and return status    Page should contain element    ${package_name_so}    10s
        Run keyword if    '${status}'=='False'    Reload page
        ...    ELSE    Exit for loop
    END
    ${package_thoihan}    SeleniumLibrary.Get text    ${package_thoihan_cma_retail}
    ${thoihan_so}    Lay gia tri thoi han    ${thoihan}
    Should Be Equal As Strings    ${thoihan_so}    ${package_thoihan}
    ${discount_so_cma}    SeleniumLibrary.Get text    ${package_chietkhau_cma_retail}
    ${discount_so}    Lay gia tri discount    ${discount_so_cma}
    Should contain    ${discount_so}    ${discount}
    ${pricesaudiscount}    SeleniumLibrary.Get text    ${package_giasaugiamgia_cma_retail}
    ${pricesaudiscount_cma}    Get price from string    ${pricesaudiscount}
    Should Be Equal    ${pricesaudiscount_cma}    ${giasaugiamgia}
    ${pricetruocdiscount}    SeleniumLibrary.Get text    ${package_giatruocgiamgia_cma_retail}
    ${pricetruocdiscount_cma}    Get price from string    ${pricetruocdiscount}
    Should Be Equal    ${pricetruocdiscount_cma}    ${giatruocgiamgia}

Lay gia tri thoi han
    [Arguments]    ${thoihan}
    ${thoihan_nam}    Divide    ${thoihan}    12
    ${thoihan_int}    Convert to integer    ${thoihan_nam}
    ${thoihan_str}    Convert to string    ${thoihan_int}
    ${thoi_han}    StringFormat.Format String    {0} năm    ${thoihan_str}
    Return from keyword    ${thoi_han}

Lay gia tri discount
    [Arguments]    ${get_text}
    ${get_text}    Replace String    ${get_text}    Tặng    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    ,    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    đ    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    ${SPACE}    ${EMPTY}
    Return from keyword    ${get_text}

Validate thong tin tren KMA
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang goi dich vu kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    50s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
    ${expire_date}    Lay expire date
    ${expire_on}    SeleniumLibrary.Get text    ${lbl_expire_on}
    should be equal as strings    ${expire_on}    ${expire_date}
    Unselect Frame
    Neu hien thi popup sap het han thi dong lai
    Select Frame    ${iframe_kma}
    Validate thong tin gian hang    ${retailer_code}    ${packagename}    ${expire_date}

Vao trang thong tin gian hang kma
    [Arguments]    ${retailer_code}
    Click to element    ${menu_item_ttgh_cma}
    sleep    10s

Validate thong tin gian hang
    [Arguments]    ${retailer_code}    ${package_name}    ${expire_date}
    Vao trang thong tin gian hang kma    ${retailer_code}
    Wait until element is visible    ${lbl_tengianhang_ttgh_cma}    30s
    ${retailercode}    SeleniumLibrary.Get text    ${lbl_tengianhang_ttgh_cma}
    Should be equal as strings    ${retailercode}    ${retailer_code}
    ${packagename}    SeleniumLibrary.Get text    ${lbl_goidv_ttgh_cma}
    Should be equal as strings    ${packagename}    ${package_name}
    ${branchnum}    SeleniumLibrary.Get text    ${lbl_sochinhanh_ttgh_cma}
    Should be equal as strings    ${branchnum}    1
    ${expiredate}    SeleniumLibrary.Get text    ${lbl_ngayhethan_ttgh_cma}
    Should be equal as strings    ${expiredate}    ${expire_date}

Lay expire date
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time2}    Add Time To Date    ${time}    364 days
    ${time_get}    Convert date    ${time2}    result_format=%d/%m/%Y
    Return from keyword    ${time_get}

Neu hien thi popup sap het han thi dong lai
    ${status}=    Run Keyword And Return Status    Element should be visible    ${popup_gh_saphethan_cma}
    Run Keyword If    "${status}" == "True"    Dong popup gian hang sap het han

Dong popup gian hang sap het han
    Click to element    ${cb_khonghienthilai_popupghshh_cma}
    Click element js    ${btn_close_popupghshh_cma}

Kiem tra goi dang la dung thu
    [Arguments]    ${retailer_id}
    FOR    ${time}    IN RANGE    5
        ${package_name}    Get retailer package info    ${retailer_id}
        sleep    3s
        Exit For Loop If    '${package_name}'=='Gói dùng thử'
    END
    Run keyword if    '${package_name}'!='Gói dùng thử'    Reset goi ve dung thu tren qlkv    ${retailer_id}
