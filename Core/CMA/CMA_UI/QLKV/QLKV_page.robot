*** Variables ***
${txt_searchretailer_qlkv}    //input[@ng-model='searchParam']    # textbox search retailer cua qlkv
${txt_username_qlkv}    //input[@id='UserName']    # textbox username QLKV
${txt_password_qlkv}    //input[@id='Password']    # textbox password cua qlkv
${btn_submit_qlkv}    //input[@type='submit']    # button submit dang nhap cua qlkv
${ddl_contracttype}    (//span[@class='k-icon k-i-arrow-s'])[1]    # dropdown contract type - goi dich vu qlkv
${ddl_item_contracttype}    (//ul[@class='k-list k-reset'])[4]//li[contains(text(),'{0}')]    # dropdown list item ten goi QLKV
${btn_update_qlkv}    //*[@ng-click='create()']    # button update qlkv
${dtp_expires_on_qlkv}    //input[@k-ng-model='retailer.ExpiryDate']    # datetime picker expires on
