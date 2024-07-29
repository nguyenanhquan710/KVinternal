*** Settings ***
Suite Setup       Init test environment CRM    ${env}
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

*** Variables ***



*** Keywords ***
Tao SO co ban tai khoan sale
    [Arguments]    ${ten_campaign}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${so_cuahang}    ${khuyenmai_tien}    ${khuyenmai_thang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}
    open browser    ${CRM_URL}    Chrome    alias=salebrowser
    Maximize Browser Window
    sleep    2s
    ${username_sale}    ${password_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    ${username_sm}    ${password_sm}    ${fullname_sm}    Lay thong tin user    ${CRM_USER_SM}
    ${username_dsd}    ${password_dsd}    ${fullname_dsd}    Lay thong tin user    ${CRM_USER_DSD}
    Den trang danh sach SO
    Bam tao moi SO
    Nhap thong tin SO co ban    ${ten_campaign}    ${fullname_sm}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${tongtientruocdiscount}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${fullname_sm}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtientruocdiscount}    0    0
    ${SO_ID}    Lay SO ID
    open browser    ${CRM_URL}    Chrome    alias=dsdbrowser
    Maximize Browser Window
    sleep    2s
    Den trang danh sach SO
    Den trang SO cho DSD/BDM xac nhan khong thay SO vua tao    ${SO_ID}
    Before test giao dien CRM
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
    Validate thong tin SO kma    ${goi_hopdong}    ${thoi_han}    ${khuyenmai_tien}    ${tongtiensaudiscount}    ${tongtientruocdiscount}
    Close all browsers
