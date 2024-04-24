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
