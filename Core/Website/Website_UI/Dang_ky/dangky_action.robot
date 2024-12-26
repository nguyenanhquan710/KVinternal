*** Settings ***
Resource          dangky_page.robot
Resource          ../HomePage/homepage_page.robot
Resource          ../../../Share/computation.robot
Library           ExcelLibrary
Library           SeleniumLibrary

*** Keywords ***
Click button dang ky de den trang dang ky
    Click button    ${btn_dangky}
    Select Window    locator=NEW
    wait until element is visible    ${lbl_taotkdungthu}    10s
    Element text should be    ${lbl_taotkdungthu}    Tạo tài khoản dùng thử miễn phí

Nhap thong tin dang ky
    [Arguments]    ${quoc_gia}    ${khu_vuc}
    ${name}    Random name
    Log    Ten khach la ${name}
    ${phone}    Random phone
    Log    SDT khach la ${phone}
    SeleniumLibrary.Input Text    ${txt_hoten}    ${name}
    SeleniumLibrary.Input Text    ${txt_sodienthoai}    ${phone}
    #select from list by value    ${ddl_quocgia}    Vietnam
    Click to element    ${ddl_quocgia}
    ${ddl_item_quocgia_dc}    Format String    ${ddl_item_quocgia}    ${quoc_gia}
    Click to element    ${ddl_item_quocgia_dc}
    Click to element    ${ddl_khuvuc}
    SeleniumLibrary.Input Text    ${ddl_khuvuc}    ${khu_vuc}
    ${ddl_item_khuvuc_dc}    Format String    ${ddl_item_khuvuc}    ${khu_vuc}
    Click to element    ${ddl_item_khuvuc_dc}
    Wait Until Element Is Enabled    ${btn_tieptuc}    3s
    Click button    ${btn_tieptuc}
    Return from keyword    ${name}    ${phone}

In ket qua chay
    [Arguments]    ${item_cell}    ${fullname}    ${phone}    ${score_limit}    ${score_setting}    ${captcha_code}
    write excel cell    ${item_cell}    1    ${fullname}
    write excel cell    ${item_cell}    2    ${phone}
    write excel cell    ${item_cell}    3    ${score_limit}
    write excel cell    ${item_cell}    4    ${score_setting}
    write excel cell    ${item_cell}    5    ${captcha_code}
    Exit for loop

In thong tin dang ky
    [Arguments]    ${fullname}    ${phone}    ${score_limit}    ${score}    ${captcha_code}
    ${name}    random phone
    open excel document    ketquado.xlsx    ${name}
    ${item_cell}    set variable    0
    FOR    ${i}    IN RANGE    1000
        ${item_cell}    Sum    ${item_cell}    1
        ${get_data_col}    Read excel cell    ${item_cell}    1
        ${data_col}    convert to string    ${get_data_col}
        log    data is ${data_col}
        Run keyword if    '${data_col}'=='${None}'    In ket qua chay    ${item_cell}    ${fullname}    ${phone}    ${score_limit}    ${score}    ${captcha_code}
    END
    save excel document    ketquado.xlsx

Xac minh co phai robot
    ${get_score_limit}    Get element attribute    ${value_score_limit}    value
    ${score_limit}    Convert to number    ${get_score_limit}
    ${get_score}=    Get Element Attribute    ${value_score}    value
    ${score}    Convert to number    ${get_score}
    ${get_captcha_code}    Get element attribute    ${value_captcha_code}    value
    Run keyword if    ${score_limit} > ${score}    Capcha popup should be visible
    ...    ELSE    OTP page is visible
    Return from keyword    ${score_limit}    ${score}    ${get_captcha_code}

Capcha popup should be visible
    Wait until element is visible    ${popup_captcha}    3s
    ${get_captcha_code}    Get element attribute    ${value_captcha_code}    value
    SeleniumLibrary.Input Text    ${txt_captcha}    ${get_captcha_code}
    Click element    ${btn_xacnhancaptcha}
    OTP page is visible    823565

OTP page is visible
    [Arguments]    ${text}
    Wait Until Element Is Visible    ${lbl_nhapmaxacthuc}
    ${items}    Get Length    ${text}
    ${element_list}=    Get WebElements    ${txt_nhapOTP}
    FOR    ${item}    IN RANGE    0    ${items}
        Wait Until Element Is Enabled    ${element_list[${item}]}    3s
        Press Key    ${element_list[${item}]}    ${text[${item}]}
        Log    press ${text[${item}]}
    END

Click button dung thu mien phi
    Click button    ${btn_dungthumienphi}
    wait until element is visible    ${lbl_taotkdungthu_mobile}    3s
    Element text should be    ${lbl_taotkdungthu_mobile}    Tạo tài khoản dùng thử miễn phí
    Sleep    3s

Nhap thong tin dang ky mobile
    [Arguments]    ${quoc_gia}    ${khu_vuc}
    ${name}    Random name
    Log    Ten khach la ${name}
    ${phone}    Random phone
    Log    SDT khach la ${phone}
    SeleniumLibrary.Input Text    ${txt_hoten}    ${name}
    SeleniumLibrary.Input Text    ${txt_sodienthoai}    ${phone}
    Click to element    ${ddl_quocgia}
    ${ddl_item_quocgia_dc}    Format String    ${ddl_item_quocgia}    ${quoc_gia}
    Click to element    ${ddl_item_quocgia_dc}
    Click to element    ${ddl_khuvuc}
    SeleniumLibrary.Input Text    ${ddl_khuvuc}    ${khu_vuc}
    ${ddl_item_khuvuc_dc}    Format String    ${ddl_item_khuvuc}    ${khu_vuc}
    Click to element    ${ddl_item_khuvuc_dc}
    Wait Until Element Is Enabled    ${btn_guimaxacthuc_mobile}    3s
    Click button    ${btn_guimaxacthuc_mobile}
    Return from keyword    ${name}    ${phone}

Xac minh co phai robot mobile
    ${get_score_limit}    Get element attribute    ${value_score_limit}    value
    ${score_limit}    Convert to number    ${get_score_limit}
    ${get_score}=    Get Element Attribute    ${value_score}    value
    ${score}    Convert to number    ${get_score}
    ${get_captcha_code}    Get element attribute    ${value_captcha_code}    value
    Run keyword if    ${score_limit} > ${score}    Capcha page should be visible mobile
    ...    ELSE    OTP page is visible mobile
    Return from keyword    ${score_limit}    ${score}    ${get_captcha_code}

Capcha page should be visible mobile
    Wait until element is visible    ${lbl_xacminhrobot_mobile}    3s
    ${get_captcha_code}    Get element attribute    ${value_captcha_code}    value
    SeleniumLibrary.Input Text    ${txt_captcha_mobile}    ${get_captcha_code}

OTP page is visible mobile
    Wait Until Element Is Visible    ${lbl_nhapmaxacthuc_mobile}

Tao cua hang
    [Arguments]    ${category_name}    ${retailer_code}
    Wait until element is visible    ${lbl_haytaocuahangcuaban}    7s
    Chon nganh hang kinh doanh    ${category_name}
    Sendkey To Element    ${txt_retailer_code}    ${retailer_code}
    Click To Element    ${btn_taocuahang}
    Wait until element is visible    ${lbl_taothanhcong}

Chon nganh hang kinh doanh
    [Arguments]    ${category_name}
    Wait Until Element Is Visible    ${lbl_chonnganhhang}    3s
    ${lt_category}    Format String    ${lt_nganhhang}    ${category_name}
    Click To Element    ${lt_category}
