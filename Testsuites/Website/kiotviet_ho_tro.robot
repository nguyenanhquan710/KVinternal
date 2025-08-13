*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien kiotviet
Suite Teardown    Close all browsers
Library           RequestsLibrary
Library           SeleniumLibrary
Library           Collections
Library           OperatingSystem
Resource          ../../Config/EnvWebsite/envi.robot
Library           DateTime
Library           String

*** Test Cases ***
Check luồng User Story đi đến trang hướng dẫn sử dụng của phần Hàng hóa từ page Hỗ trợ
#    [Tags]    dev    stg    live    kiotviet    ho_tro_01
    Click menu hỗ trợ
    Kiểm tra hiển thị popup chọn nhóm ngành hàng để được tư vấn và hỗ trợ
    Click chọn option bán buôn, bán lẻ trên popup chọn nhóm ngành hàng
    Kiểm tra website chuyển đến trang giới hỗ trợ
    Click button hàng hóa
    Kiểm tra website chuyển đến trang hướng dẫn hàng hóa + Validate Trang hướng dẫn hiển thị đúng dư liệu bình thường

Check luồng tìm kiếm trong page Hỗ trợ
#    [Tags]    dev    stg    live    kiotviet    ho_tro_02
    Click menu hỗ trợ
    Kiểm tra hiển thị popup chọn nhóm ngành hàng để được tư vấn và hỗ trợ
    Click chọn option bán buôn, bán lẻ trên popup chọn nhóm ngành hàng
    Kiểm tra website chuyển đến trang giới hỗ trợ
    Nhập giá trị tìm kiếm vào ô tìm kiếm và validate kết quả tìm được    Hàng hóa

*** Keywords ***
Click menu hỗ trợ
    wait until element is visible    ${menu_ho_tro}
    click element                    ${menu_ho_tro}

Kiểm tra hiển thị popup chọn nhóm ngành hàng để được tư vấn và hỗ trợ
    wait until element is visible    ${popup_chon_nhom_nganh_hang}

Click chọn option bán buôn, bán lẻ trên popup chọn nhóm ngành hàng
    click element    ${option_ban_buon_ban_le}

Kiểm tra website chuyển đến trang giới hỗ trợ
    wait until element is visible    ${h2_title_trang_ho_tro}    30s

Click button hàng hóa
    click element    ${button_hang_hoa}

Kiểm tra website chuyển đến trang hướng dẫn hàng hóa + Validate Trang hướng dẫn hiển thị đúng dư liệu bình thường
    @{windows}    get window handles
    ${lengt}  get length     ${windows}
    ${i}    evaluate   ${lengt}-1
    switch window                       ${windows}[${i}]
    wait until element is visible    ${title_huong_dan_sd_danh_muc_hang_hoa}    30s
    ${url}    get location
    log    ${url}
    should be equal    ${url}    https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/huong-dan-hang-hoa/danh-muc-hang-hoa/
    scroll element into view         ${button_dung_thu_mien_phi}
    wait until element is visible    ${button_dung_thu_mien_phi}

Nhập giá trị tìm kiếm vào ô tìm kiếm và validate kết quả tìm được
    [Arguments]    ${input_text}
    wait until element is visible       ${input_textbox_tim_kiem}
    input text                          ${input_textbox_tim_kiem}    ${input_text}
    press keys                          ${input_textbox_tim_kiem}     ENTER
    wait until element is visible       ${title_ket_qua_tim_kiem}    30s
*** Variables ***
${menu_ho_tro}                              //span[normalize-space()='Hỗ trợ']
${popup_chon_nhom_nganh_hang}               //p[text()='Chọn nhóm ngành hàng để được tư vấn và hỗ trợ']
${option_ban_buon_ban_le}                   //a[@data-redirect='retailer']
${h2_title_trang_ho_tro}                    //h2[text()='Chào mừng bạn đến với trang hỗ trợ của KiotViet']
${button_hang_hoa}                          //a[@href='https://www.kiotviet.vn/huong-dan-su-dung-kiotviet/huong-dan-hang-hoa/danh-muc-hang-hoa/']
${title_huong_dan_sd_danh_muc_hang_hoa}     //span[text()='Hướng dẫn sử dụng Danh mục hàng hóa']
${button_dung_thu_mien_phi}                 //button/span[text()='Dùng thử miễn phí']
${input_textbox_tim_kiem}                   //input[@placeholder='Chúng tôi có thể giúp bạn như thế nào?']
${title_ket_qua_tim_kiem}                   //span[@class="supportSearch-main_right-result" and contains(text(),'đã tìm thấy')]