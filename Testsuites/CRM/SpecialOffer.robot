*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Suite Teardown    SeleniumLibrary.Close all browsers
Test Setup
Library           SeleniumLibrary    #Test Teardown    After test giao dien CRM
Resource          ../../Config/EnvCRM/envi_crm.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          ../../Core/CRM/CRM_UI/Special_Offer/special_offer_action.robot
Resource          ../../Core/Share/sikuli.robot
Resource          ../../Core/CMA/CMA_UI/Dang_nhap_CMA/dangnhapcma_action.robot
Resource          ../../Core/CMA/CMA_UI/Dang_nhap_CMA/dangnhapcma_page.robot
Resource          ../../Core/CMA/CMA_UI/KMA_Management/kma_management_action.robot
Library           RequestsLibrary
Library           Process

*** Variables ***

*** Test Cases ***    ten_campaign                      ten_banggia                           loai_hddv    goi_hdddv     thoi_han    gian_hang           so_cuahang    khuyenmai_tien    khuyenmai_thang    tongtien_truocdiscount    tongtien_saudiscount
TaoSO                 [Tags]                            STG                                   CRM          golive
                      [Template]                        Tao SO co ban tai khoan sale
                      Internal test                     Bảng giá chung                        Bán          Gói hỗ trợ    12          testautokhongsua    1             200000            0                  2400000                   2200000

Get verf code         [Template]                        Get verify code
                      kms_kvcrm_test_02@kiotviet.com    Kiotviet@125!                         Sale

CheckQR-SO            [Template]                        Xem thong tin chuyen khoan tren SO
                      nguyenhue0899874547

*** Keywords ***
Tao SO co ban tai khoan sale
    [Arguments]    ${ten_campaign}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${so_cuahang}    ${khuyenmai_tien}    ${khuyenmai_thang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}
    open browser    ${CRM_URL}    Chrome    alias=salebrowser
    Maximize Browser Window
    sleep    2s
    ${username_sale}    ${password_sale}    ${passphrase_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    ${username_sm}    ${password_sm}    ${passphrase_sm}    ${fullname_sm}    Lay thong tin user    ${CRM_USER_SM}
    ${username_dsd}    ${password_dsd}    ${passphrase_dsd}    ${fullname_dsd}    Lay thong tin user    ${CRM_USER_DSD}
    Dang nhap thanh cong    ${username_sale}    ${password_sale}    ${passphrase_sale}    Sale
    Den trang danh sach SO
    Bam tao moi SO
    Nhap thong tin SO co ban    ${ten_campaign}    ${fullname_sm}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${tongtientruocdiscount}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${fullname_sm}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtientruocdiscount}    0    0
    ${SO_ID}    Lay SO ID
    open browser    ${CRM_URL}    Chrome    alias=dsdbrowser
    Maximize Browser Window
    sleep    2s
    Dang nhap thanh cong    ${username_dsd}    ${password_dsd}    ${passphrase_dsd}    DSD
    Den trang danh sach SO
    Den trang SO cho DSD/BDM xac nhan khong thay SO vua tao    ${SO_ID}
    Before test giao dien CRM
    Dang nhap thanh cong    ${username_sm}    ${password_sm}    ${passphrase_sm}    SM
    Vao danh sach noti click vao noti cua SO    ${SO_ID}
    Tai trang chi tiet SO chon Edit
    Nhap ma khuyen mai tien va luu    ${khuyenmai_tien}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${fullname_sale}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${fullname_sale}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${khuyenmai_tien}    0
    Switch browser    salebrowser
    Reload page
    Sale vao danh sach thong bao click vao thong bao    ${SO_ID}    ${fullname_sm}
    Tai trang chi tiet SO chon Chuyen DSD/BDM duyet    ${fullname_dsd}
    Validate thong tin chi tiet SO    ${ten_campaign}    Chờ phê duyệt    ${fullname_sale}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${khuyenmai_tien}    0
    Switch browser    dsdbrowser
    Reload page
    DSD vao danh sach thong bao click vao thong bao chuyen duyet
    DSD xac nhan duyet SO    ${SO_ID}
    Switch browser    salebrowser
    Reload page
    Sale vao danh sach thong bao click vao noti SO da duoc duyet thanh cong    ${SO_ID}
    Sale play SO
    Validate thong tin chi tiet SO    ${ten_campaign}    CMA    ${fullname_sale}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${khuyenmai_tien}    0
    Dang nhap cma retail    ${ten_gianhang}    admin    kiotviet123456
    Vao trang goi dich vu kma    ${ten_gianhang}
    Validate thong tin SO kma    ${goi_hopdong}    ${thoi_han}    ${khuyenmai_tien}    ${tongtiensaudiscount}    ${tongtientruocdiscount}
    Close all browsers

Get verify code
    [Arguments]    ${googleuser}    ${passphrase}    ${role}
    #${passphrase}    Set variable    Kiotviet@1234
    #${googleuser}    Set variable    kms_kvcrm_test_04@kiotviet.com
    ${result}=    Run Process    echo ${passphrase}| authenticator --data Auth\\${role} generate --refresh once    shell=TRUE
    ${match}    Get Regexp Matches    ${result.stdout}    ${googleuser}: ([\\d]{6})    1
    ${ver_code}    Set variable    ${match}[0]

Xem thong tin chuyen khoan tren SO
    [Arguments]    ${ten_gianhang}
    open browser    ${CRM_URL}    Chrome    alias=salebrowser
    Maximize Browser Window
    sleep    2s
    ${username_sale}    ${password_sale}    ${passphrase_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    Dang nhap thanh cong    ${username_sale}    ${password_sale}    ${passphrase_sale}    Sale
    Den trang danh sach SO
    Nhap ten gian hang vao o search    ${ten_gianhang}
    Click button Search tren danh sach SO
    Click vao detail SO    ${ten_gianhang}
    Click vao thong tin chuyen khoan tren SO    ${ten_gianhang}
    Close Browser
