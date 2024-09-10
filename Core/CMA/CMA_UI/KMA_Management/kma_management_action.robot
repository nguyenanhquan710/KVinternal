*** Settings ***
Library           SeleniumLibrary
Library           StringFormat
Resource          kma_management_page.robot
Library           String
Resource          ../../../Share/computation.robot
Resource          ../Dang_nhap_CMA/dangnhapcma_action.robot

*** Keywords ***
Vao trang thong tin gian hang kma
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

Validate ten goi tren KMA
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang thong tin gian hang kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    30s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
