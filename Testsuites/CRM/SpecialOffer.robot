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

*** Test Cases ***    ten_campaign                  ten_banggia                     loai_hddv                          goi_hdddv                  thoi_han              gian_hang            so_cuahang    khuyenmai_tien    khuyenmai_thang    tongtien_truocdiscount    tongtien_saudiscount
TaoSO                 [Template]                    Tao SO co ban tai khoan sale
                      Khuyến mãi tháng 1            Bảng giá chung                  Bán                                Gói hỗ trợ                 12                    test04032024         1             200000            0                  2400000                   2200000

testthuti             ${credential}=                Create Dictionary               UserName=admin                     Password=123
                      ${headers1}=                  Create Dictionary               Content-Type=application/json      Retailer=test04032024
                      Create Session                ali                             https://api-man.kvpos.com:8443     headers=${headers1}        verify=True
                      ${resp}=                      Post Request                    ali                                /api/auth/salelogin        data=${credential}
                      Should Be Equal As Strings    ${resp.status_code}             200
                      Log                           ${resp.json()}
                      Log                           ${resp.cookies}
                      ${bearertoken}                Get Value From Json             ${resp.json()}                     $..BearerToken
                      Log                           ${bearertoken}
                      ${bearertoken}=               Set variable                    ${bearertoken}[0]
                      ${bearertoken}=               Catenate                        Bearer                             ${bearertoken}
                      Log                           ${bearertoken}
                      #Return From Keyword          ${bearertoken}                  ${resp.cookies}
                      ${header}                     Create Dictionary               Authorization=${bearertoken}
                      ${params}                     Create Dictionary               format=json
                      Create Session                lolo                            https://portal-kma-dev.kvip.fun    cookies=${resp.cookies}
                      ${resp1}=                     RequestsLibrary.Get Request     lolo                               /v1/me/specialOffer        params=${params}      headers=${header}
                      Log                           ${resp1.request.body}
                      Log                           ${resp1.json()}
                      log                           ${resp1.status_code}
                      Return From Keyword           ${resp1}                        ${resp1.status_code}

test                  Init test CMA environment     test04032024
                      ${special_offer_id}           Get data from kma api           /v1/me/specialOffer?format=json    $.special_offer_id

*** Keywords ***
Tao SO co ban tai khoan sale
    [Arguments]    ${ten_campaign}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${so_cuahang}    ${khuyenmai_tien}    ${khuyenmai_thang}    ${tongtientruocdiscount}    ${tongtiensaudiscount}
    open browser    ${CRM_URL}    Chrome    alias=salebrowser
    Maximize Browser Window
    sleep    2s
    ${username_sale}    ${password_sale}    ${fullname_sale}    Lay thong tin user    ${CRM_USER_SALE}
    ${username_sm}    ${password_sm}    ${fullname_sm}    Lay thong tin user    ${CRM_USER_SM}
    ${username_dsd}    ${password_dsd}    ${fullname_dsd}    Lay thong tin user    ${CRM_USER_DSD}
    Dang nhap thanh cong    ${username_sale}    ${password_sale}
    Den trang danh sach SO
    Bam tao moi SO
    Nhap thong tin SO co ban    ${ten_campaign}    ${fullname_sm}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${ten_gianhang}    ${tongtientruocdiscount}
    Validate thong tin chi tiet SO    ${ten_campaign}    Lưu tạm    ${fullname_sm}    ${ten_gianhang}    ${ten_banggia}    ${loai_hddv}    ${goi_hopdong}    ${thoi_han}    ${so_cuahang}    ${tongtientruocdiscount}    ${tongtientruocdiscount}    0    0
    ${SO_ID}    Lay SO ID
    open browser    ${CRM_URL}    Chrome    alias=dsdbrowser
    Maximize Browser Window
    sleep    2s
    Dang nhap thanh cong    ${username_dsd}    ${password_dsd}
    Den trang danh sach SO
    Den trang SO cho DSD/BDM xac nhan khong thay SO vua tao    ${SO_ID}
    Before test giao dien CRM
    Dang nhap thanh cong    ${username_sm}    ${password_sm}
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
    Dang nhap cma retail    ${ten_gianhang}    admin    123
    Vao trang thong tin gian hang kma
    Validate thong tin SO kma    ${goi_hopdong}    ${thoi_han}    ${khuyenmai_tien}    ${tongtiensaudiscount}    ${tongtientruocdiscount}
    Close all browsers
