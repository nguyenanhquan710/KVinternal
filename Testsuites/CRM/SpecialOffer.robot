*** Settings ***
Suite Setup       Init test environment CRM    ${env}
Test Setup        Before test giao dien CRM
Library           SeleniumLibrary    #Test Teardown    After test giao dien CRM
Resource          ../../Config/EnvCRM/envi_crm.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          ../../Core/CRM/CRM_UI/Special_Offer/special_offer_action.robot

*** Test Cases ***    ten_campaign            ten_sale                                                                          ten_sm                      ten_dsd                  ten_banggia       loai_hddv    goi_hdddv     thoi_han    gian_hang       so_cuahang    khuyenmai_tien    khuyenmai_thang    tongtien_truocdiscount    tongtien_saudiscount
TaoSO                 [Template]              Tao SO co ban tai khoan sale
                      Khuyến mãi tháng 1      Lê Hoàng Phi - TSSGN3                                                             Lê Thị Hường - SM TSSGN3    Lê Thị Ánh Hồng - DSD    Bảng giá chung    Bán          Gói hỗ trợ    12          test04032024    1             200000            0                  2400000                   2200000

testthuti             Dang nhap thanh cong    phi.lh                                                                            Golive123
                      Click to element        ${icon_noti}
                      ${noti_so}              Format String                                                                     ${item_noti}                5685
                      Click to element        //*[contains(text(),'5685')]//parent::div//*[contains(text(), 'Lê Thị Hường')]

*** Keywords ***
Tao SO co ban tai khoan sale
    [Arguments]    ${ten_campaign}    ${ten_sale}    ${ten_sm}    ${ten_dsd}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${so_cuahang}    ${khuyenmai_tien}    ${khuyenmai_thang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}
    Dang nhap thanh cong    phi.lh    Golive123
    Den trang danh sach SO
    Bam tao moi SO
    Nhap thong tin SO co ban    ${ten_campaign}    ${ten_sm}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${tongtientruocdiscount}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${ten_sm}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtientruocdiscount}    0    0
    ${SO_ID}    Lay SO ID
    Close browser
    Before test giao dien CRM
    Dang nhap thanh cong    huong.lt2    Golive123
    Vao danh sach noti click vao noti cua SO    ${SO_ID}
    Tai trang chi tiet SO chon Edit
    Nhap ma khuyen mai tien va luu    ${khuyenmai_tien}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    ${ten_sale}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${ten_sale}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    200000    0
    Close browser
    Before test giao dien CRM
    Dang nhap thanh cong    phi.lh    Golive123
    Sale vao danh sach thong bao click vao thong bao    ${SO_ID}    ${ten_sm}
    Tai trang chi tiet SO chon Chuyen DSD/BDM duyet    ${ten_dsd}
    Validate thong tin chi tiet SO    ${ten_campaign}    Chờ phê duyệt    ${ten_sale}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}    200000    0
    Close browser
    Before test giao dien CRM
    Dang nhap thanh cong    hong.lta1    Golive123
    DSD vao danh sach thong bao click vao thong bao chuyen duyet
    DSD xac nhan duyet SO    ${SO_ID}
    Close Browser
    Before test giao dien CRM
    Dang nhap thanh cong    phi.lh    Golive123
    Sale vao danh sach thong bao click vao noti SO da duoc duyet thanh cong    ${SO_ID}
    Sale play SO
