*** Variables ***
${subdir_dangky}    /dang-ky/    # subdirectory man dang ky
${lbl_taotkdungthu}    //*[@class='cursor-pointer']
${ddl_quocgia}    //*[@id='wrap-input-country']    #dropdown quoc gia
${ddl_item_quocgia}    //*[contains(@class,"focus-select")]//ul//li[contains(text(),"{0}")]    #dropdownlist item
${ddl_khuvuc}     //*[@id='wrap-input-address']//input    #dropdown khu vuc
${ddl_item_khuvuc}    //*[contains(@class,'focus-select')]//ul//li[contains(text(),"{0}")]
${txt_hoten}      //*[@id='fullname']    #textbox ho ten
${txt_sodienthoai}    //*[@id='phone']    # textbox so dien thoai
${btn_tieptuc}    //*[contains(@class,"btn-primary register")]    #nut tiep tuc trang tao tk dung thu mien phi
${value_score}    //*[@id='captchav3-score']    # gia tri score cua phien dang ky
${value_score_limit}    //*[@id='captchav3-score-limit']    #gia tri score trong setting
${value_captcha_code}    //*[@id='captchav3-authentication-code']    # value capcha code
${txt_captcha}    //*[@id='captcha_code']    # textbox capcha code
${lbl_nhapmaxacthuc}    //*[@class='register-web-title_step']    # label nhap ma xac thuc cua OTP
${popup_captcha}    //*[@class='popup-register-purchase popup-captcha']    # popup captcha
${lbl_taotkdungthu_mobile}    //*[@class='register-mobile-title_step']    # label tao tai khoan dung thu mien phi page dang ky mobile
${btn_guimaxacthuc_mobile}    //*[@class='btn btn-primary register-button send-otp register-in-one-step btn-sm btn-arrow-right btn-js-register']    # button gui ma xac thuc mobile
${lbl_xacminhrobot_mobile}    //*[@class='register-mobile-title_step' and contains(text(),'Xác minh bạn không phải robot') ]    # label xac minh ban khong phai robot mobile
${txt_captcha_mobile}    //*[@id='authentication_code']    # textbox capcha code
${lbl_nhapmaxacthuc_mobile}    //*[@class='register-mobile-title_step' and contains(text(),'Nhập mã xác thực')]    # label nhap ma xac thuc mobile
${txt_nhapOTP}    //input[@class='form-control otp-webnumber' and contains(@id,'phone')]    # textbox nhap OTP
${lbl_haytaocuahangcuaban}    //*[@class='register-finalweb-title']    # label Hay tao cua hang cua ban
${txt_chonnganhhang}    //*[@class='register-choose-industry']    # box chon nganh hang kinh doanh
${lbl_chonnganhhang}    //*[contains(text(), 'Hãy chọn ngành hàng kinh doanh của bạn')]    # label hay chon nganh hang kinh doanh cua ban
${lt_nganhhang}    //span[contains(text(), '{0}')]    # linktext nganh hang
${txt_retailer_code}    //input[@name='retailer_code']    # textbox ten cua hang
${btn_taocuahang}    //*[@class='btn-primary btn-register-success']
${lbl_taothanhcong}    //*[contains(text(),'Cửa hàng của bạn đã sẵn sàng')]    # label cua hang cua ban da san sang
${btn_xacnhancaptcha}    //*[@class='btn btn-primary register-button btn-js-buy']    # button xac nhan captcha
