*** Variables ***
${subdir_phidv}    /phi-dich-vu    # subdirectory man phi dich vu
${menu_item_phidv}    //span[contains(text(),'Phí dịch vụ')]    #Menu item phi dich vu
${box_category}    //span[contains(text(),'{0}')]    #man hinh phi dich vu - nganh hang thoi trang
${lbl_pricetitle_category}    //*[@class='price-service']//*[@class='price-title']    #label Bang phi dich vu nganh hang
${lbl_desc_detail_goihotro}    //*[@class='price-packagename' and text()='Gói hỗ trợ ']//following-sibling::div[@class='price-info']//*[@class='price-description']//ul//li    #mo ta chi tiet goi ho tro
${package_title_goihotro}    //*[@class="package-name" and text()='GÓI HỖ TRỢ']//parent::div[@class='package-feature-items']//*[@class='package-title']    #Danh sach title tinh nang goi ho tro
${package_feature_goihotro}    //*[@class="package-name" and text()='GÓI HỖ TRỢ']//parent::div[@class='package-feature-items']//*[@class='package-title' and text()='{0}']//parent::div//following-sibling::ul//li    #Tinh nang goi ho tro theo title
${lbl_package_price_goihotro}    //*[@class='price-packagename' and text()='Gói hỗ trợ ']//following-sibling::div[@class='price-info']//*[@class='price-value']
${lbl_package_price_goicn}    //*[@class='price-packagename' and text()='Gói chuyên nghiệp ']//following-sibling::div[@class='price-info']//*[@class='price-value']    # gia goi chuyen nghiep
${lbl_desc_detail_goicn}    //*[@class='price-packagename' and text()='Gói chuyên nghiệp ']//following-sibling::div[@class='price-info']//*[@class='price-description']//ul//li    #mo ta chi tiet goi chuyen nghiep
