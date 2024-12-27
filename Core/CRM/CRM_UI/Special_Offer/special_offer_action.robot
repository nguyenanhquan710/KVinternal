*** Settings ***
Library           SeleniumLibrary
Resource          ../../../Share/computation.robot
Resource          special_offer_page.robot
Resource          ../Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../../Share/javascript.robot

*** Keywords ***
Bam tao moi SO
    Sleep    3s
    Click element js    ${btn_AddSpecialOffer}
    Page Should Contain Element    ${lbl_createnewso}    20s

Den trang danh sach SO
    Sleep    3s
    Click to element    ${menu_item_specialoffer}

Nhap thong tin SO co ban
    [Arguments]    ${ten_campaign}    ${ten_nguoixuly}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${tongtientruocdiscount}
    sleep    5s
    Click to element    ${ddl_campaign_name}
    SeleniumLibrary.Input Text    ${txt_searchcampaign_name}    ${ten_campaign}
    Click to element    ${item_ketqua_campaign_name}
    ${ngaybatdau}    ${giobatdau}    Lay thoi gian bat dau
    ${ngayketthuc}    ${gioketthuc}    Lay thoi gian ket thuc
    SeleniumLibrary.Input Text    ${txt_ngaybatdau}    ${ngaybatdau}
    SeleniumLibrary.Input Text    ${txt_giobatdau}    ${giobatdau}
    SeleniumLibrary.Input Text    ${txt_ngayketthuc}    ${ngayketthuc}
    SeleniumLibrary.Input Text    ${txt_gioketthuc}    ${gioketthuc}
    Click element    ${lbl_nguoixuly}
    Click to element    ${ddl_nguoixuly}
    SeleniumLibrary.Input Text    ${txt_search_nguoixuly}    ${ten_nguoixuly}
    Click to element    ${item_nguoixuly}
    Click button    ${btn_themgianhang}
    Select Window    locator=NEW
    SeleniumLibrary.Input Text    ${txt_search_gianhang_opt}    ${ten_gianhang}
    Click to element    ${btn_search_gianhang}
    Click to element    ${item_gianhang_opt}
    Select Window    locator=MAIN
    sleep    2s
    Execute javascript    window.scrollTo(0,200)
    Click to element    ${ddl_loai_banggia}
    ${item_banggia_input}    Format String    ${item_banggia}    ${ten_banggia}
    Click to element    ${item_banggia_input}
    Click to element    ${ddl_loai_hddv}
    sleep    2s
    ${item_loai_hddv_input}    Format String    ${item_loai_hddv}    ${loai_hddv}
    Click to element    ${item_loai_hddv_input}
    Click to element    ${ddl_goihopdong}
    ${item_goihopdong_input}    Format String    ${item_goihopdong}    ${goi_hopdong}
    Click to element    ${item_goihopdong_input}
    Click to element    ${ddl_thoihan}
    Execute javascript    window.scrollTo(0,700)
    ${item_thoihan_input}    Format String    ${item_thoihan}    ${thoi_han}
    Click to element    ${item_thoihan_input}
    ${tt_truocdiscount}    Get price    ${lbl_tongtientruocdiscount}
    Should be equal    ${tt_truocdiscount}    ${tongtientruocdiscount}
    ${tt_saudiscount}    Get price    ${lbl_tongtiensaudiscount}
    Should be equal    ${tt_saudiscount}    ${tongtientruocdiscount}
    Click to element    ${lbl_tongtiensaudiscount}
    Scroll Element Into View    ${btn_save}
    Click to element    ${btn_save}
    Wait until element is visible    ${alert_themmoithanhcong}    20s
    Click element js    ${btn_dongalert}

Lay thoi gian bat dau
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time2}    Add time to date    ${time}    00:02:00    result_format=datetime    exclude_millis=yes
    ${time3}    Convert date    ${time2}    result_format=%H:%M
    ${time4}    Convert date    ${time2}    result_format=%Y-%m-%d
    Return from keyword    ${time4}    ${time3}

Lay thoi gian ket thuc
    ${time}    Get current date    result_format=datetime    exclude_millis=yes
    ${time2}    Add time to date    ${time}    00:10:00    result_format=datetime    exclude_millis=yes
    ${time3}    Convert date    ${time2}    result_format=%H:%M
    ${time4}    Convert date    ${time2}    result_format=%Y-%m-%d
    Return from keyword    ${time4}    ${time3}

Validate thong tin chi tiet SO
    [Arguments]    ${ten_campaign}    ${trang_thai}    ${nguoi_xuly}    ${ten_gianhang}    ${loai_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtien_truoc_discount}    ${tongtien_sau_discount}    ${khuyenmai_tien}    ${khuyenmai_thang}
    Sleep    10s
    Wait until element is visible    ${value_tencampaign}    10s
    Element Should Contain    ${value_tencampaign}    ${ten_campaign}
    Element Should Contain    ${value_trangthai}    ${trang_thai}
    Element Text Should be    ${value_nguoixuly}    ${nguoi_xuly}
    Element Text Should Be    ${value_tengianhang}    ${ten_gianhang}
    Element Text Should be    ${value_loaibanggia}    ${loai_banggia}
    Element Text Should Be    ${value_loaihddv}    ${loai_hddv}
    Element Text Should Be    ${value_goihopdong}    ${goi_hopdong}
    Element Text Should Be    ${value_thoihan}    ${thoi_han}
    Element Text Should Be    ${value_socuahang}    ${so_cuahang}
    ${tt_truocdiscount}    Get Price    ${value_tongtientruocdiscount}
    Should be equal    ${tt_truocdiscount}    ${tongtien_truoc_discount}
    ${tt_saudiscount}    Get Price    ${value_tongtiensaudiscount}
    Should be equal    ${tt_saudiscount}    ${tongtien_sau_discount}
    ${km_tien}    Get Price    ${value_khuyenmaitien}
    Should be equal    ${km_tien}    ${khuyenmai_tien}
    Element Text Should Be    ${value_khuyenmaithang}    ${khuyenmai_thang}

Lay SO ID
    ${url}    Get location
    ${string1}    fetch from right    ${url}    record=
    ${string2}    fetch from left    ${string1}    &mode
    Return from keyword    ${string2}

Vao danh sach noti click vao noti cua SO
    [Arguments]    ${SO_id}
    Click to element    ${icon_noti}
    ${noti_so}    Format String    ${item_noti}    ${SO_id}
    Click to element    ${noti_so}

Tai trang chi tiet SO chon Edit
    Sleep    3s
    Select Window    locator=NEW
    Click to element    ${btn_edit_SO}

Nhap ma khuyen mai tien va luu
    [Arguments]    ${khuyenmai_tien}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${ten_nguoixuly}
    Click to element    ${ddl_nguoixuly}
    SeleniumLibrary.Input Text    ${txt_search_nguoixuly}    ${ten_nguoixuly}
    Click to element    ${item_nguoixuly}
    Click to element    ${icon_khuyenmaitien}
    ${menhgia_voucher}    Get menh gia voucher    ${khuyenmai_tien}
    Wait Until Element Is Visible    ${txt_timmavoucher}
    SeleniumLibrary.Input Text    ${txt_timmavoucher}    ${menhgia_voucher}
    Sleep    3s
    Click element js    ${item_voucher}
    Click to element    ${btn_apdung_voucher}
    ${tt_truocdiscount}    Get price    ${lbl_tongtientruocdiscount}
    Should be equal    ${tt_truocdiscount}    ${tongtientruocdiscount}
    ${tt_saudiscount}    Get price    ${lbl_tongtiensaudiscount}
    Should be equal    ${tt_saudiscount}    ${tongtiensaudiscount}
    Scroll Element Into View    ${btn_save}
    Click to element    ${btn_save}
    Neu hien messege confirm co thay doi truoc do thi xac nhan

Get menh gia voucher
    [Arguments]    ${discount}
    ${menhgia}    Divide    ${discount}    100000
    ${menhgia_int}    Convert to integer    ${menhgia}
    ${menhgia_st}    Convert to string    ${menhgia_int}
    ${menhgia_voucher}    StringFormat.Format String    {0}k    ${menhgia_st}
    Return from keyword    ${menhgia_voucher}

Sale vao danh sach thong bao click vao thong bao
    [Arguments]    ${SO_id}    ${SM_name}
    Sleep    3s
    Click to element    ${icon_noti}
    Sleep    2s
    ${noti_so}    Format String    ${item_noti_SMchuyenSale}    ${SO_id}    ${SM_name}
    Click to element    ${noti_so}

Tai trang chi tiet SO chon Chuyen DSD/BDM duyet
    [Arguments]    ${ten_DSD}
    Sleep    3s
    Select Window    locator=NEW
    Click to element    ${btn_ChuyenDSD/BDMduyet}
    Wait Until Element Is Visible    ${lbl_chonDSD}    10s
    ${status}=    Run Keyword And Return Status    Element Text Should Be    ${txt_chonDSD}    ${ten_DSD}
    Run Keyword If    '${status}'=='False'    Tim va chon DSD    ${ten_DSD}
    ...    ELSE    Click to element    ${btn_xacnhan_chonDSD}

Tim va chon DSD
    [Arguments]    ${ten_DSD}
    Click to element    ${txt_chonDSD}
    sleep    3s
    #Wait Until Element Is Visible    ${txt_searchDSD}
    SeleniumLibrary.Input Text    ${txt_searchDSD}    ${ten_DSD}
    Click to element    ${item_DSD}
    Click to element    ${btn_xacnhan_chonDSD}

DSD vao danh sach thong bao click vao thong bao chuyen duyet
    Sleep    3s
    Click to element    ${icon_noti}
    Sleep    3s
    Click to element    ${item_noti_chuyenDSDduyet}

DSD xac nhan duyet SO
    [Arguments]    ${SO_id}
    Sleep    3s
    Select Window    locator=NEW
    Wait Until Element Is Visible    ${lbl_SOchoDSDxacnhan}    7s
    ${btn_xacnhan}    Format String    ${btn_DSDxacnhan}    ${SO_id}
    Click to element    ${btn_xacnhan}
    Handle Alert
    ${lbl_trangthai}    Format String    ${lbl_trangthaiSO_DSDxacnhan}    ${SO_id}    Đã đồng ý
    Wait Until Element Is Visible    ${lbl_trangthai}    10s

Sale vao danh sach thong bao click vao noti SO da duoc duyet thanh cong
    [Arguments]    ${SO_id}
    Sleep    3s
    Click to element    ${icon_noti}
    Sleep    2s
    ${noti_so}    Format String    ${item_noti_duyetthanhcong}    ${SO_id}
    Click to element    ${noti_so}

Sale play SO
    Sleep    3s
    Select Window    locator=NEW
    Click to element    ${btn_play}
    Wait Until Element Is Visible    ${popup_confirmplaySO}    10s
    Click to element    ${btn_yes_confirmplaySO}
    Sleep    5s
    Wait Until Element Is Visible    ${btn_tamdung_SO}    10s

Den trang SO cho DSD/BDM xac nhan khong thay SO vua tao
    [Arguments]    ${SO_id}
    sleep    3s
    Click element js    ${btn_SOchoDSDxacnhan}
    Wait Until Element Is Visible    ${lbl_SOchoDSDxacnhan}    7s
    ${btn_xacnhan}    Format String    ${btn_DSDxacnhan}    ${SO_id}
    Page Should Not Contain Element    ${btn_xacnhan}
    #Click element js    ${icon_Home}

Neu hien messege confirm co thay doi truoc do thi xac nhan
    Sleep    3s
    ${status}=    Run Keyword And Return Status    Element should be visible    ${msg_confirm_dacothaydoitruocdo}
    Run keyword if    "${status}" == "True"    Click to element    ${btn_xacnhan_dacothaydoi_muonluu}

Nhap ten gian hang vao o search
    [Arguments]    ${ten_gianhang}
    Click to element    ${txt_tengianhangso}
    SeleniumLibrary.Input Text    ${txt_tengianhangso}    ${ten_gianhang}

Click button search tren danh sach SO
    Click element    ${btn_search_dsso}

Click vao detail SO
    [Arguments]    ${ten_gianhang}
    ${lbl_tengianhang_cl}    StringFormat.Format String    ${lbl_tengianhang_dsso}    ${ten_gianhang}
    sleep    3s
    click element js    ${lbl_tengianhang_cl}

Click vao thong tin chuyen khoan tren SO
    [Arguments]    ${ten_gianhang}
    click element    ${btn_thongtinchuyenkhoanso}
    ${title_popup_ttckSO}    Format String    ${txt_title_popup_thong_tin_chuyen_khoan_so}    ${ten_gianhang}
    Wait Until Element Is Visible    ${title_popup_ttckSO}
    Wait Until Element Is Visible    ${txt_noi_dung_popup_ttck_so}
