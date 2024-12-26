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
Library           DateTime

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
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}    ${year_mua}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang goi dich vu kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    50s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
    ${expire_date}    Tinh expire date dang ky goi    ${year_mua}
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
    Run keyword if    '${package_name}'!='Gói dùng thử'    Reset goi ve dung thu tren qlkv va cho    ${retailer_id}

Kiem tra goi dang la chuyen nghiep
    [Arguments]    ${retailer_id}
    FOR    ${time}    IN RANGE    5
        ${package_name}    Get retailer package info    ${retailer_id}
        sleep    3s
        Exit For Loop If    '${package_name}'=='Gói chuyên nghiệp'
    END
    Run keyword if    '${package_name}'!='Gói chuyên nghiệp'    Reset goi ve chuyen nghiep tren qlkv va cho    ${retailer_id}

Validate thong tin sau khi gia han goi cn cao cap tren kma
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}    ${year_mua}    ${month_km}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang goi dich vu kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    50s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
    ${expire_date}    Tinh expire date gia han goi cn cao cap    ${year_mua}    ${month_km}
    ${expire_on}    SeleniumLibrary.Get text    ${lbl_expire_on}
    should be equal as strings    ${expire_on}    ${expire_date}
    Unselect Frame
    Neu hien thi popup sap het han thi dong lai
    Select Frame    ${iframe_kma}
    Validate thong tin gian hang    ${retailer_code}    ${packagename}    ${expire_date}

Kiem tra goi dang la ho tro
    [Arguments]    ${retailer_id}
    FOR    ${time}    IN RANGE    5
        ${package_name}    Get retailer package info    ${retailer_id}
        sleep    3s
        Exit For Loop If    '${package_name}'=='Gói hỗ trợ'
    END
    Run keyword if    '${package_name}'!='Gói chuyên nghiệp'    Reset goi ve ho tro tren qlkv va cho    ${retailer_id}

Kiem tra goi dang la cao cap
    [Arguments]    ${retailer_id}
    FOR    ${time}    IN RANGE    5
        ${package_name}    Get retailer package info    ${retailer_id}
        sleep    3s
        Exit For Loop If    '${package_name}'=='Gói cao cấp'
    END
    Run keyword if    '${package_name}'!='Gói cao cấp'    Reset goi ve cao cap tren qlkv va cho    ${retailer_id}

Lay expire date gia han goi cao cap 1 nam
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time2}    Add Time To Date    ${time}    365 days
    FOR    ${i}    IN RANGE    0    2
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
    Return from keyword    ${time_result}

Validate thong tin sau khi gia han goi tren kma
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}    ${year_mua}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang goi dich vu kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    50s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
    ${expire_date}    Tinh expire date gia han goi    ${year_mua}
    ${expire_on}    SeleniumLibrary.Get text    ${lbl_expire_on}
    should be equal as strings    ${expire_on}    ${expire_date}
    Unselect Frame
    Neu hien thi popup sap het han thi dong lai
    Select Frame    ${iframe_kma}
    Validate thong tin gian hang    ${retailer_code}    ${packagename}    ${expire_date}

Lay tong so thang mua
    [Arguments]    ${year}    ${month_km}
    ${num1}    Convert To Number    ${year}
    ${num2}    Convert To Number    ${month_km}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x*12+y    namespace=${result_ns}
    Return From Keyword    ${result}

Tinh expire date gia han goi cn cao cap
    [Arguments]    ${year_mua}    ${month_km}
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year_previous}    Sum    ${Year_bd}    ${year_mua}
    ${Year_next}    Sum    ${Year_previous}    1
    ${Month_previous}=    Convert Date    ${time}    result_format=%m
    ${get_month_previous}    Convert to integer    ${Month_previous}
    ${Month_sum}    Sum    ${Month_previous}    ${month_km}
    ${get_month_sum}    Convert to integer    ${Month_sum}
    ${Year}=    Set Variable If    ${get_month_sum}>12    ${Year_next}    ${Year_previous}
    ${get_year}=    Convert to integer    ${Year}
    ${Month_next}    Minus    ${Month_sum}    12
    ${get_month_next}    Convert to integer    ${Month_next}
    ${Month}=    Set Variable If    ${get_month_next}>0    ${get_month_next}    ${get_month_sum}
    ${get_month}=    Evaluate    '${Month}'.zfill(2)
    ${tupleContainingEndDate}=    Evaluate    calendar.monthrange(${get_year}, ${Month})[1]
    ${Day}=    Set Variable If    ${get_day}>${tupleContainingEndDate}    ${tupleContainingEndDate}    ${get_day}
    ${get_day}=    Evaluate    '${Day}'.zfill(2)
    ${time2}    Set variable    ${get_year}-${get_month}-${get_day} 00:00
    ${time_result}    Convert date    ${time2}    result_format=%d/%m/%Y
    Return from keyword    ${time_result}

Tinh expire date gia han goi
    [Arguments]    ${year_mua}
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year}    Sum    ${Year_bd}    ${year_mua}
    ${Month}=    Convert Date    ${time}    result_format=%m
    ${get_month}=    Evaluate    '${Month}'.zfill(2)
    ${get_day}=    Evaluate    '${day}'.zfill(2)
    ${get_year}=    Convert to integer    ${Year}
    ${time2}    Set variable    ${get_year}-${get_month}-${day} 00:00
    ${time2}    Convert date    ${time2}    result_format=%d/%m/%Y
    Return from keyword    ${time2}

Tinh expire date dang ky goi
    [Arguments]    ${year_mua}
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${Year_bd}=    Convert Date    ${time}    result_format=%Y
    ${day}    Convert Date    ${time}    result_format=%d
    ${get_day}    Convert to integer    ${day}
    ${Year}    Sum    ${Year_bd}    ${year_mua}
    ${Month}=    Convert Date    ${time}    result_format=%m
    ${get_month}=    Evaluate    '${Month}'.zfill(2)
    ${get_day}=    Evaluate    '${day}'.zfill(2)
    ${get_year}=    Convert to integer    ${Year}
    ${time2}    Set variable    ${get_year}-${get_month}-${day} 00:00
    ${time2}    Convert date    ${time2}
    ${time3}    Subtract Time From Date    ${time2}    1 day    result_format=%d/%m/%Y
    Return from keyword    ${time3}
    [Teardown]

Tinh so du sau khi nap
    [Arguments]    ${sodutruoc}    ${sodunap}
    ${sodu_sau}    Sum    ${sodutruoc}    ${sodunap}
    ${sodu_s}    Convert to integer    ${sodu_sau}
    ${sodu}    Convert to string    ${sodu_s}
    Return from keyword    ${sodu}

Validate thong tin sau khi nap tien
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${sodu_truockhinap}    ${sotien_nap}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang thanh toan KMA    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${lbl_soduhientai}    50s
    ${sodu_ht}    Get price    ${lbl_soduhientai}
    ${sodu_kq}    Tinh so du sau khi nap    ${sodu_truockhinap}    ${sotien_nap}
    Should be equal    ${sodu_ht}    ${sodu_kq}

Vao trang thanh toan KMA
    [Arguments]    ${retailer_code}
    ${url}    StringFormat.Format String    ${CMA_URL}#/KmaManagement#kiotcash    ${retailer_code}
    Go to    ${url}
    sleep    5s

Tinh ngay het han khi nang goi
    [Arguments]    ${yearmua}    ${month_km}
    ${from_date}=    Get Current Date    result_format=datetime    exclude_millis=true
    ${year_mua}    Evaluate    (${month_km}//12)+${yearmua}
    ${month_mua}    Evaluate    ${month_km}%12
    ${year_subtract}    evaluate    ${from_date.year}+${year_mua}
    ${month_subtract}    evaluate    ${from_date.month}+${month_mua}
    ${month_next}    Evaluate    ${month_subtract}-12
    ${month_final}=    Set Variable If    ${month_next}>0    ${month_next}    ${month_subtract}
    ${year_next}    Evaluate    ${year_subtract}+1
    ${year}    Set Variable If    ${month_subtract}>12    ${year_next}    ${year_subtract}
    ${tupleContainingEndDate}=    Evaluate    calendar.monthrange(${from_date.year}, ${from_date.month})[1]
    ${day_last}=    Set Variable if    ${from_date.day}>${tupleContainingEndDate}    ${tupleContainingEndDate}    ${from_date.day}
    ${month}=    Evaluate    '${month_final}'.zfill(2)
    ${day}=    Evaluate    '${day_last}'.zfill(2)
    ${pre_end_date}    CATENATE    SEPARATOR=-    ${year}    ${month}    ${day}
    ${result}    Convert Date    ${pre_end_date}    result_format=%d/%m/%Y
    Return From Keyword    ${result}

Validate thong tin sau khi nang goi cao cap tren KMA
    [Arguments]    ${retailer_code}    ${user}    ${password}    ${packagename}    ${year_mua}    ${month_km}
    Dang nhap cma retail    ${retailer_code}    ${user}    ${password}
    Vao trang goi dich vu kma    ${retailer_code}
    Wait until element is visible    ${iframe_kma}    20s
    Select Frame    ${iframe_kma}
    Wait until element is visible    ${package_name_current_cma_retail}    50s
    ${package_name}    SeleniumLibrary.Get text    ${package_name_current_cma_retail}
    Should Be Equal As Strings    ${package_name}    ${packagename}
    ${expire_date}    Tinh ngay het han khi nang goi    ${year_mua}    ${month_km}
    ${expire_on}    SeleniumLibrary.Get text    ${lbl_expire_on}
    should be equal as strings    ${expire_on}    ${expire_date}
    Unselect Frame
    Neu hien thi popup sap het han thi dong lai
    Select Frame    ${iframe_kma}
    Validate thong tin gian hang    ${retailer_code}    ${packagename}    ${expire_date}
