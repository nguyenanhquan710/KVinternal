*** Variables ***
${menu_item_specialoffer}    //ul[@id='largeNav']//*[@id='menubar_item_SpecialOffer']    # menu item special offer
${btn_AddSpecialOffer}    //*[@id='SpecialOffer_listView_basicAction_Add_Special_Offer']    # button thêm mới special offer
${lbl_createnewSO}    //*[contains(text(),'Creating New Special Offer')]    # label creating new special offer trang them moi SO
${ddl_campaign_name}    //*[@id='name']//parent::td//following-sibling::td//*[@class='chzn-container chzn-container-single']    # dropdownlist ten campaign
${txt_searchcampaign_name}    //*[@class='chzn-container chzn-container-single chzn-container-active']//*[@class='chzn-drop']//input    # textbox tim kiem ten campaign
${item_ketqua_campaign_name}    //*[@class='chzn-results']//li[@class='active-result highlighted']    # ket qua tim kiem theo campaign name
${ddl_loai_banggia}    //*[@name='pricing_type']//following-sibling::div    # dropdown loai bang gia
${item_banggia}    //*[@class='chzn-results']//li[contains(text(),'{0}')]    # item bang gia trong loai bang gia
${ddl_loai_hddv}    //*[@name='software_contract_type']//following-sibling::div    # dropdown loai hop dong dich vu
${item_loai_hddv}    //*[@class='chzn-results']//li[contains(text(),'{0}')]    # item loai hop dong dich vu
${ddl_goihopdong}    //*[@name='package_name']//following-sibling::div    # dropdown goi hop dong
${item_goihopdong}    //*[@class='chzn-results']//li[contains(text(),'{0}')]    # item goi hop dong
${ddl_thoihan}    //*[@name='month_count']//following-sibling::div    # dropdown thoi han so thang
${item_thoihan}    //*[@name='month_count']//following-sibling::div//*[@class='chzn-results']//li[contains(text(),'12')]    # item thoi han so thang
${ddl_nguoixuly}    //*[@class='assigned_user_frame']    # dropdownlist nguoi xu ly
${txt_search_nguoixuly}    //*[@class='select2-search']//input    # textbox tim kiem nguoi xu ly
${item_nguoixuly}    //*[@class='select2-result-sub']//li[contains(@class,'highlighted')]    # item ket qua tim kiem nguoi xu ly
${btn_themgianhang}    //*[@id='addMerchantPromotionBtn']    # button them gian hang
${txt_search_gianhang_opt}    //*[@id='searchvalue']    # textbox search gian hang theo opt
${item_gianhang_opt}    //tbody//td[1]//a[@id='Potentials_globalSearch_row_1_link']    # item ket qua tim kiem gian hang theo opt
${btn_search_gianhang}    //*[@id='popupSearchButton']    # Button search gian hang
${txt_giobatdau}    //*[@id='SpecialOffer_editView_fieldName_time_start_at']    # textbox gio bat dau
${txt_gioketthuc}    //*[@id='SpecialOffer_editView_fieldName_time_expire_at']    # textbox gio ket thuc
${lbl_nguoixuly}    //*[@id='handled_by']
${btn_save}       //*[@class='btn btn-success so-submit']    # button save SO
${lbl_tongtiensaudiscount}    //*[@id='demo-price-after-discount']    # label tong tien sau discount
${lbl_tongtientruocdiscount}    //*[@id='demo-price-before-discount']    # lable tong tien truoc discount
${btn_dongalert}    //*[@class='btn btn-info btn-close-popup-result']    # button dong alert
${alert_themmoithanhcong}    //*[contains(text(),'Thêm mới Special Offer thành công!')]    # alert thong bao them moi SO thanh cong
${txt_ngaybatdau}    //*[@id='SpecialOffer_editView_fieldName_start_at']    # textbox ngay bat dau
${txt_ngayketthuc}    //*[@id='SpecialOffer_editView_fieldName_expire_at']    # textbox ngay ket thuc
${value_tencampaign}    //*[@id='SpecialOffer_detailView_fieldValue_name']//span    # gia tri ten campaign trang chi tiet SO
${value_trangthai}    //*[@id='SpecialOffer_detailView_fieldValue_special_offer_status']//span    # gia tri trang thai SO trang chi tiet SO
${value_nguoixuly}    //*[@id='SpecialOffer_detailView_fieldValue_handled_by']//span    # gia tri nguoi xu ly trang chi tiet SO
${value_loaibanggia}    //*[@id='SpecialOffer_detailView_fieldValue_pricing_type']//span    # gia tri loai bang gia trang chi tiet SO
${value_loaihddv}    //*[@id='SpecialOffer_detailView_fieldValue_software_contract_type']//span    # gia tri loai hop dong dich vu chi tiet SO
${value_goihopdong}    //*[@id='SpecialOffer_detailView_fieldValue_package_name']//span    # gia tri goi hop dong trang chi tiet SO
${value_thoihan}    //*[@id='SpecialOffer_detailView_fieldValue_month_count']//span    # gia tri thoi han trang chi tiet SO
${value_socuahang}    //*[@id='SpecialOffer_detailView_fieldValue_branch_count']//span    # gia tri so cua hang trang chi tiet SO
${value_tongtientruocdiscount}    //*[@id='SpecialOffer_detailView_fieldValue_software_price_before_discount']//span    # gia tri tong tien truoc discount trang chi tiet SO
${value_tongtiensaudiscount}    //*[@id='SpecialOffer_detailView_fieldValue_software_price_after_discount']//span    # gia tri tong tien sau discount trang chi tiet SO
${value_khuyenmaitien}    //*[@id='SpecialOffer_detailView_fieldValue_software_price_discount']//span    # gia tri khuyen mai tien trang chi tiet SO
${value_khuyenmaithang}    //*[@id='SpecialOffer_detailView_fieldValue_discount_month_count']//span    # gia tri khuyen mai so thang trang chi tiet SO
${value_tengianhang}    //*[@id='SpecialOffer_detailView_fieldValue_merchant_code']//span    # gia tri ten gian hang thang trang chi tiet SO
${btn_edit_SO}    //*[contains(@id,'EDIT')]    # button edit SO trang chi tiet SO
${icon_khuyenmaitien}    //*[@id='SpecialOffer_editView_fieldName_software_price_discount']//following-sibling::span//i    # icon nhap ma khuyen mai tien
${txt_timmavoucher}    //*[@id='search-code']    # textbox tim ma voucher
${item_voucher}    //*[@id='list-voucher-value']//input    # item voucher khuyen mai
${btn_apdung_voucher}    //*[@class='btn btn-success btn-apply-popup-select-voucher']    # button ap dung voucher
${btn_ChuyenDSD/BDMduyet}    //*[@id='SpecialOffer_detailView_basicAction_Chuyển_DSD/BDM_duyệt']    # button Chuyen DSD/BDM duyet trang chi tiet SO
${txt_chonDSD}    //*[@id='s2id_approve_id']//span    # textbox chon DSD/BDM truc tiep
${lbl_chonDSD}    //*[contains(text(),'Chọn DSD/BDM quản lý trực tiếp')]    # label chon dsd/bdm quan ly truc tiep cua popup chon dsd/bdm
${txt_searchDSD}    //*[@class='select2-search']//input    # textbox search DSD/BDM
${item_DSD}       //*[@class='select2-match']    # item ket qua tim kiem DSD
${btn_xacnhan_chonDSD}    //*[@value='Xác nhận']    # button xac nhan chon DSD duyet
${btn_DSDxacnhan}    //*[contains(@data-recordurl,'{0}')]//*[@value='Xác nhận']    # button DSD xac nhan duyet SO
${lbl_trangthaiSO_DSDxacnhan}    //*[contains(@data-recordurl,'{0}')]//*[@class='listViewEntryValue medium' and contains(text(),'{1}')][1]    # label trang thai xet duyet SO cua DSD
${btn_play}       //*[@id='SpecialOffer_detailView_basicAction_Play']    # button play SO
${popup_confirmplaySO}    //*[@id='SpecialOffer_detailView_basicAction_Play']    # popup confirm ban co muon bat dau campaign
${btn_yes_confirmplaySO}    //*[@class='btn btn-primary']    # button yes confirm play SO
${btn_tamdung_SO}    //*[@id='SpecialOffer_detailView_basicAction_Tạm_dừng']    # button tam dung SO trong trang chi tiet SO
${btn_SOchoDSDxacnhan}    //*[contains(@onclick,'DSD')]    # button SO cho DSD/BDM xac nhan
${lbl_SOchoDSDxacnhan}    //*[contains(text(),'Special Offer chờ DSD/BDM xác nhận')]    # label Special offer cho dsd/bdm xac nhan
${msg_confirm_dacothaydoitruocdo}    //*[contains(text(),'Đã có thay đổi trước đó. Bạn có chắc chắn muốn lưu?')]    # messege confirm da co thay doi truoc do. ban co chac chan muon luu
${btn_xacnhan_dacothaydoi_muonluu}    //*[@class='btn btn-success btn-comfirm-popup-chaned-before']    # button xac nhan da co thay doi truoc do, ban co chac chan muon luu
${lbl_goihopdong_addSO}    //*[contains(text(),'Gói hợp đồng')]    # Label Gói hợp đồng trang them moi SO
${btn_search_dsso}    //button[contains(text(),'Search')]    # button search man danh sach SO
${lbl_tengianhang_dsso}    //*[@class='listViewEntryValue medium' and contains(text(),'{0}')]    # label ten gian hang man danh sach SO
${txt_tengianhangso}    //input[@name='merchant_code']    # nhập tên gian hàng search so
${btn_thongtinchuyenkhoanso}    //button[contains(text(),'Thông tin chuyển khoản')]    # button thông tin chuyển khoản so
${txt_title_popup_thong_tin_chuyen_khoan_so}    //*[contains(text(),'{0}')]    # Tiêu đề popup Thông tin chuyển khoản SO
${txt_noi_dung_popup_ttck_so}    //span[@id='bank_transfer_content']    # Nội dung chuyển khoản thông tin SO
