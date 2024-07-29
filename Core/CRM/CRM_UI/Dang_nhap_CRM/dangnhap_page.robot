*** Variables ***
${txt_username}    //*[@id='username']
${txt_password}    //*[@id='password']
${btn_submit}     //button[@type='submit']
${lbl_alert}      //*[@class='alert alert-error']
${popup_list_contactsapthuhoi}    //*[@class='modal-header contentsBackground']    # popup list contact sap thu hoi
${btn_close_popuplistcontactsapthuhoi}    //*[@class='close']    # button close popup list contact sap thu hoi
${title_homepage}    //title[contains(text(),'Home')]    # title homepage
${btn_khonghienthilai}    //*[@id='dismiss-popup-getback']    # button ko hien thi lai cua popup danh sach contact sap thu hoi
${icon_noti}      //*[@id='notify-icon']//i    # icon danh sach notification
${item_noti}      //*[contains(text(),'{0}')]    # item noti cua SM ban khi sale chuyen sm add ma giam gia
${item_noti_SMchuyenSale}    //*[contains(text(),'{0}')]//parent::div//*[contains(text(), '{1}')]    # item noti khi sm chuyen ng xu ly ve sale
${item_noti_chuyenDSDduyet}    //*[@class='notify-item notification-item-wrapper '][1]    # item noti cua dsd khi sale chuyen dsd duyet
${item_noti_duyetthanhcong}    //*[contains(@data-relate-path,'{0}')][1]    # item noti cua sale bao SO duoc duyet thanh cong
${icon_Home}      //*[@id='mediumNav']//*[@class='alignMiddle ']    # icon Home
${btn_allow}      btn_allow_alert.png    # button allow cua alert chrome
${alert_chrome}    msg_browser_confirm.png    # alert hoi co cho phep show noti cua chrome
${btn_login_google}    (//*[contains(text(),'Đăng nhập bằng Google')])[1]    # button login google
${iframe_login_google}    //*[@title='Nút Đăng nhập bằng Google']    # iframe login google
${txt_email_login_google}    //*[@id='identifierId']    # textbox input email
${btn_next_login_google}    (//span[contains(text(),'Next')])[1]    # login google button next
${txt_password_login_google}    //*[@name='Passwd']    # textbox password login google
${txt_verify_code}    //input[@aria-label='Enter code']    # textbox verify authenticator code
${lt_try_another_way}    //span[contains(text(),'Try another way')]    # link text try another way
${lbl_get_verify_code}    //div[contains(text(),'Get a verification code from the')]    # Muc get a verificode from the Google Authenticator app
