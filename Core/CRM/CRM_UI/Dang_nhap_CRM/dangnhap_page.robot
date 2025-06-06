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
${ban_ghi_dau_contact}    //tbody/tr[@id='Contacts_listView_row_1']/td[2]    #bản ghi đầu tiên trong tab contact
${relatetab_contactsummary}    //a[@title='Contact Summary']    #Contact Summary
${relatetab_comment}    //li[@data-label-key='ModComments']    #Contact Comment
${relatetab_update}    //li[@data-label-key='LBL_UPDATES']    #Contact Logupdate
${relatetab_opportunities}    //li[@data-label-key='Potentials']    #Contact Opportunities
${summary_tenkh}    //label[contains(text(),'Họ & tên khách hàng')]    #Summary Họ tên KH
${comment_lhp}    //div[contains(text(),'hoai add comment')]    #Comment của Lê Hoàng Phi
${Update_tg}      //th[contains(text(),'Thời gian')]    #Logupdate thời gian
${Opt_ch}         //a[contains(text(),'Cơ hội')]    #Opt Cơ hội
${relatetab_activities}    //li[@data-label-key='Activities']    #Contact Activities
${act_tmcv}       //strong[contains(text(),'Tạo mới công việc')]    #Activities tạo mới công việc
${relatetab_ticket}    //li[@data-label-key='HelpDesk']    #Contact Ticket
${tk_loaitk}      //a[contains(text(),'Loại ticket')]    #Loại ticket
${relatetab_document}    //li[@data-label-key='Documents']    #Contact Documents
${doc_tenfd}      //a[contains(text(),'Tên Folder')]    #Tên Folder
${relatetab_lead}    //li[@data-label-key='Leads']    #Contact Leads
${lead_retailerid}    //a[contains(text(),'Retailer ID')]    #Retailer ID
${relatetab_call}    //li[@data-label-key='Call Logs']    #Contact Call Logs
${cl_tlcg}        //a[contains(text(),'Thời lượng cuộc gọi')]    #Thời lượng cuộc gọi
${relatetab_cskh}    //li[@data-label-key='CSKH SC']    #Contact CSKH SC
${cskh_nhtl}      //a[contains(text(),'Ngày hỗ trợ lại (nếu có)')]    #Ngày hỗ trợ lại
${relatetab_softpos}    //li[@data-label-key='SoftPos']    #Contact SoftPos
${sp_ttkh}        //a[contains(text(),'Tình trạng kích hoạt')]    #Tình trạng kích hoạt
${relatetab_phone}    //li[@data-label-key='Phones']    #Contact Phones
${phone_sdta}     //a[contains(text(),'Số điện thoại')]    #Số đt
