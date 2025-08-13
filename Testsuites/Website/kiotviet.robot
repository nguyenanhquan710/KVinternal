*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien
Suite Teardown    Close all browsers
Library           RequestsLibrary
Library           SeleniumLibrary
Library           Collections
Library           OperatingSystem
Resource          ../../Core/Website/Website_API/api_access.robot
Resource          ../../Config/EnvWebsite/envi.robot
Resource          ../../Core/Share/list_dictionary.robot
Resource          ../../Core/Website/Website_UI/Dang_ky/dangky_action.robot
Library           DateTime
Library           String
Resource          ../../Core/Share/report.robot

*** Test Cases ***
Check luồng User Story đi đến menu thời trang từ menubar giải pháp
    [Tags]    dev    stg    live    kiotviet    kiotviet_01
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu thời trang
    Kiểm tra website chuyển đến trang giới thiệu phần mềm bán hàng thời trang

Check luồng User Story vào các menu item của phần Giải pháp tiện ích
    [Tags]    dev    stg    live    kiotviet    kiotviet_02
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu đồng bộ sàn TMDT
    Kiểm tra link đến trang giải pháp bán hàng trên sàn TMĐT + kiểm tra trang hoạt động bình thường

    Switch về tab đầu tiên
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu tạo website bán hàng
    Kiểm tra link đến trang cung cấp website bán hàng + kiểm tra trang hoạt động bình thường

    Switch về tab đầu tiên
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu vận chuyển dễ dàng
    Kiểm tra link đến trang giải pháp giao hàng thông minh ngay trên KiotViet + kiểm tra trang hoạt động bình thường

    Switch về tab đầu tiên
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu liên kết bán hàng facebook
    Kiểm tra link đến trang Facebook POS + kiểm tra trang hoạt động bình thường

    Switch về tab đầu tiên
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu thiết bị bán hàng
    Kiểm tra link đến trang thiết bị bán hàng + kiểm tra trang hoạt động bình thường

    Switch về tab đầu tiên
    Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    Click menu hóa đơn điện tử
    Kiểm tra link đến trang hóa đơn điện tử + kiểm tra trang hoạt động bình thường


*** Keywords ***
Switch về tab đầu tiên
    @{windows}    get window handles
    switch window    ${windows}[0]

Hover vào menu Giả pháp, check hiển thị menubar Giải pháp
    mouse over    ${menu_giai_phap}
    wait until element is visible    ${title_ban_buon_ban_le}           10s
    wait until element is visible    ${title_an_uong_giai_tri}          10s
    wait until element is visible    ${title_luu_tru_lam_dep}           10s
    wait until element is visible    ${title_giai_phap_tien_ich}        10s
    wait until element is visible    ${menu_thoi_trang}                 10s

Click menu thời trang
    click element    ${menu_thoi_trang}

Kiểm tra website chuyển đến trang giới thiệu phần mềm bán hàng thời trang
    wait until element is visible       ${heading_desktop_phan_mem_quan_ly_shop}               10s
    wait until element is visible       ${heading_desktop_thoi_trang}                          10s
    wait until page contains element    ${heading_mobile_phan_mem_ql_shop_thoi_trang}          10s
    wait until element is visible       ${button_dung_thu_mien_phi_1}                          10s
    wait until element is visible       ${button_dung_thu_mien_phi_2}                          10s
    wait until element is visible       ${button_dung_thu_mien_phi_3}                          10s
    wait until element is visible       ${button_dung_thu_mien_phi_4}                          10s
    ${url}    get location
    should be equal    ${url}    https://www.kiotviet.vn/phan-mem-ban-hang-thoi-trang
    log    ${url}

Click menu đồng bộ sàn TMDT
    click element    ${menu_dong_bo_san_tmdt}

Kiểm tra link đến trang giải pháp bán hàng trên sàn TMĐT + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${HEADLINE3}     10s
    ${url}    get location
    log    ${url}
    should be equal    ${url}    https://www.kiotviet.vn/giai-phap-ban-hang-tren-san-tmdt/
    scroll element into view    ${HEADLINE24}
    wait until element is visible    ${HEADLINE24}     10s
    scroll element into view    ${button_dung_thu_mien_phi_ngay_1}
    wait until element is visible    ${button_dung_thu_mien_phi_ngay_1}    10s
    scroll element into view    ${button_dung_thu_mien_phi_ngay_2}
    wait until element is visible    ${button_dung_thu_mien_phi_ngay_2}    10s
    scroll element into view    ${button_dung_thu_mien_phi_ngay_3}
    wait until element is visible    ${button_dung_thu_mien_phi_ngay_3}    10s

Click menu tạo website bán hàng
    click element    ${menu_tao_website_ban_hang}

Click menu vận chuyển dễ dàng
    click element    ${menu_van_chuyen_de_dang}

Click menu liên kết bán hàng facebook
    click element    ${menu_lien_ket_ban_hang_fb}

Click menu thiết bị bán hàng
    click element    ${menu_thiet_bi_ban_hang}

Click menu hóa đơn điện tử
    click element    ${menu_hoa_don_dien_tu}

Kiểm tra link đến trang cung cấp website bán hàng + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${h1_tao_website_ban_hang}     10s
    ${title}    get title
    log    ${title}
    should be equal    ${title}    Cung cấp Website bán hàng tăng trưởng doanh thu
    scroll element into view    ${banner_slide}
    wait until element is visible    ${banner_slide}     10s
    scroll element into view    ${button_dung_thu_mien_phi_website_1}
    wait until element is visible    ${button_dung_thu_mien_phi_website_1}    10s
    scroll element into view    ${button_dung_thu_mien_phi_website_2}
    wait until element is visible    ${button_dung_thu_mien_phi_website_2}    10s
    scroll element into view    ${button_trai_nghiem_ngay_website_1}
    wait until element is visible    ${button_trai_nghiem_ngay_website_1}    10s
    scroll element into view    ${button_trai_nghiem_ngay_website_2}
    wait until element is visible    ${button_trai_nghiem_ngay_website_2}    10s

Kiểm tra link đến trang giải pháp giao hàng thông minh ngay trên KiotViet + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${h3_giai_phap_giao_hang_thong_minh}     10s
    ${url}    get location
    log    ${url}
    should be equal    ${url}    https://www.kiotviet.vn/giai-phap-giao-hang-ngay-tren-kiotviet/
    scroll element into view    ${h3_ban_nen_su_dung_tinh_nang_giao_hang}
    wait until element is visible    ${h3_ban_nen_su_dung_tinh_nang_giao_hang}    10s
    scroll element into view    ${h3_hay_de_kiotviet_dong_hang_cung_ban}
    wait until element is visible    ${h3_hay_de_kiotviet_dong_hang_cung_ban}    10s

Kiểm tra link đến trang Facebook POS + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${h1_giai_phap_ban_hang_fanpage}     10s
    ${url}    get location
    log    ${url}
    should be equal    ${url}    https://www.kiotviet.vn/facebook-pos-lp/
    scroll element into view    ${h3_fb_pos_co_gi_dac_biet}
    wait until element is visible    ${h3_fb_pos_co_gi_dac_biet}    10s
    scroll element into view    ${h3_hay_de_kiotviet_dong_hang_cung_ban}
    wait until element is visible    ${h3_hay_de_kiotviet_dong_hang_cung_ban}    10s

Kiểm tra link đến trang thiết bị bán hàng + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${text_banner_thanh_thoi_ban_hang}     10s
    ${url}    get location
    log    ${url}
    should be equal    ${url}    https://www.kiotviet.vn/phi-dich-vu
    scroll element into view    ${title_thiet_bi_ho_tro_ban_hang}
    wait until element is visible    ${title_thiet_bi_ho_tro_ban_hang}     10s
    scroll element into view    ${thiet_bi_ban_hang}
    wait until element is visible    ${thiet_bi_ban_hang}    10s

Kiểm tra link đến trang hóa đơn điện tử + kiểm tra trang hoạt động bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${h1_giai_phap_hoa_don_dt_va_chu_ky_so}     10s
    ${title}    get title
    log    ${title}
    should be equal    ${title}    KiotViet - Hóa đơn điện tử và Chữ ký số
    scroll element into view    ${h3_hoa_don_dien_tu}
    wait until element is visible    ${h3_hoa_don_dien_tu}     10s
    scroll element into view    ${h3_chu_ky_so}
    wait until element is visible    ${h3_chu_ky_so}    10s

*** Variables ***
${menu_giai_phap}                               //span[text()='Giải pháp']
${title_ban_buon_ban_le}                        //div[@class="industry-all-text"]/div[text()='Bán buôn, bán lẻ']
${title_an_uong_giai_tri}                       //div[@class="industry-all-text"]/div[text()='Ăn uống, giải trí']
${title_luu_tru_lam_dep}                        //div[@class="industry-all-text"]/div[text()='Lưu trú, làm đẹp']
${title_giai_phap_tien_ich}                     //div[@class="solution-list"]/h4[text()='Giải pháp tiện ích']
${menu_thoi_trang}                              //div[contains(@class,'industry-all-major industry-sale-major') and normalize-space()='Thời trang']

${heading_desktop_phan_mem_quan_ly_shop}        //h1[@class="heading-desktop" and text()='Phần mềm quản lý shop']
${heading_desktop_thoi_trang}                   //h1[@class="heading-desktop" and text()='Thời trang']
${heading_mobile_phan_mem_ql_shop_thoi_trang}   //h1[@class="heading-mobile" and text()='Phần mềm quản lý shop Thời trang']
${button_dung_thu_mien_phi_1}                   //button[@id="show_signup" and text()=' Dùng thử miễn phí ']
${button_dung_thu_mien_phi_2}                   //div[@class="card-box"]//button[text()=' Dùng thử miễn phí ']
${button_dung_thu_mien_phi_3}                   //div[@class="industry-highlights-main"]//button[text()=' Dùng thử miễn phí ']
${button_dung_thu_mien_phi_4}                   //h3[text()=' Hãy để KiotViet đồng hành kinh doanh cùng bạn ']/following-sibling::button[text()=' Dùng thử miễn phí ']

${menu_dong_bo_san_tmdt}                        //h4[text()='Đồng bộ sàn TMĐT']
${HEADLINE3}                                    //div[@id="HEADLINE3"]/h3[normalize-space()='Giải pháp quản lý bán hàng trên sàn thương mại điện tử']
${HEADLINE24}                                   //h3[text()='Bán hàng mọi nơi - Quản lý thảnh thơi']
${button_dung_thu_mien_phi_ngay_1}              //div[@id="HEADLINE27"]/h3[text()='Dùng thử miễn phí ngay']
${button_dung_thu_mien_phi_ngay_2}              //div[@id="HEADLINE35"]/h3[text()='Dùng thử miễn phí ngay']
${button_dung_thu_mien_phi_ngay_3}              //div[@id="HEADLINE38"]/h3[text()='Dùng thử miễn phí ngay']

${menu_tao_website_ban_hang}                    //h4[text()='Tạo Website bán hàng']
${menu_van_chuyen_de_dang}                      //h4[text()='Vận chuyển dễ dàng']
${menu_lien_ket_ban_hang_fb}                    //h4[text()='Liên kết bán hàng Facebook']
${menu_thiet_bi_ban_hang}                       //h4[text()='Thiết bị bán hàng']
${menu_hoa_don_dien_tu}                         //h4[text()='Hóa đơn điện tử']

${h1_tao_website_ban_hang}                      //h1[text()='Tạo website bán hàng ']
${banner_slide}                                 //div[contains(@class,'banner--slides')]
${button_dung_thu_mien_phi_website_1}           //button/p[text()='Dùng thử miễn phí']
${button_dung_thu_mien_phi_website_2}           //a[text()='Dùng thử miễn phí']
${button_trai_nghiem_ngay_website_1}            (//a[@href="/theme-store/"]//p[text()='Trải nghiệm ngay'])[1]
${button_trai_nghiem_ngay_website_2}            //a[@href="https://www.kiotviet.vn/dang-ky/"]//p[text()='Trải nghiệm ngay']

${h3_giai_phap_giao_hang_thong_minh}            //h3[normalize-space()='Giải pháp giao hàng thông minh ngay trên KiotViet']
${h3_ban_nen_su_dung_tinh_nang_giao_hang}       //h3[contains(text(),"Bạn nên sử dụng tính năng giao hàng")]
${h3_hay_de_kiotviet_dong_hang_cung_ban}        //h3[contains(text(),"Hãy để KiotViet đồng hành kinh doanh cùng bạn")]

${h1_giai_phap_ban_hang_fanpage}                //h1[normalize-space()='Giải pháp quản lý bán hàng Fanpage nhanh chóng']
${h3_fb_pos_co_gi_dac_biet}                     //h3[contains(text(),'Facebook POS của KiotViet có gì đặc biệt?')]

${text_banner_thanh_thoi_ban_hang}              //div[contains(text(),'Thảnh thơi bán hàng')]
${title_thiet_bi_ho_tro_ban_hang}               //p[(text()='Thiết bị hỗ trợ bán hàng')]
${thiet_bi_ban_hang}                            //div[@id="thiet-bi-ban-hang"]

${h1_giai_phap_hoa_don_dt_va_chu_ky_so}         //h1[normalize-space()='Giải pháp Hóa đơn điện tử và Chữ ký số KiotViet']
${h3_hoa_don_dien_tu}                           //h3[text()='Hóa đơn điện tử']
${h3_chu_ky_so}                                 //h3[text()='Chữ ký số']