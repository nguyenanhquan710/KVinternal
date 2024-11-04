*** Variables ***
${iframe_kma}     //*[@id='iframe-kma']    # iframe kma tren retail
${package_name_cma_retail}    //*[@class='package-sale-text' and contains(text(),'{0}')]    # ten goi trang kma tren retail
${package_thoihan_cma_retail}    //*[@class='package-sale-txt d-flex flex-column']    # thoi han cua goi hop dong cma retail
${package_chietkhau_cma_retail}    //*[@class='package-sale-parcel-name']    # chiet khau cua goi o cma retail
${package_giasaugiamgia_cma_retail}    //*[@class='package-sale-price-new']    # gia sau giam gia cua goi hop dong o cma retail
${package_giatruocgiamgia_cma_retail}    //*[@class='package-sale-price-old']    # gia truoc giam gia cua goi hop dong o cma retail
${package_name_current_cma_retail}    //*[contains(@class,'package-introduce-name text-uppercase bg-introduce-name')]    # package name hien tai cua gian hang retail
${lbl_expire_on}    //*[@class='package-introduce-end package-introduce-unexpired']    # label ngay het han trang goi dich vu kma
${menu_item_ttgh_cma}    //*[contains(text(),'Thông tin gian hàng')]    # Menu item Thong tin gian hang cua kma
${lbl_tengianhang_ttgh_cma}    //span[@class='profile-info-item-label' and contains(text(),'Tên gian hàng')]//following-sibling::span[@class='profile-info-item-value']    # label Ten gian hang trang Thong tin gian hang kma
${lbl_goidv_ttgh_cma}    //span[@class='profile-info-item-label' and contains(text(),'Gói dịch vụ')]//following-sibling::span[@class='profile-info-item-value']    # label Goi dich vu trang Thong tin gian hang kma
${lbl_sochinhanh_ttgh_cma}    //span[@class='profile-info-item-label' and contains(text(),'Số chi nhánh')]//following-sibling::span[@class='profile-info-item-value']    # label So chi nhanh trang Thong tin gian hang kma
${lbl_ngayhethan_ttgh_cma}    //span[@class='profile-info-item-label' and contains(text(),'Ngày hết hạn')]//following-sibling::span[@class='profile-info-item-value']    # label So chi nhanh trang Ngay het han kma
${popup_gh_saphethan_cma}    //*[@class='swiper-slide swiper-slide-active']    # popup gian hang sap het han cua cma
${cb_khonghienthilai_popupghshh_cma}    //*[@class='checkmark']    # checkbox khong hien thi lai lan sau cua popup gian hang sap het han
${btn_close_popupghshh_cma}    (//*[@class='vodal-close'])[1]    # button close popup gian hang sap het han
${lbl_soduhientai}    //*[@class='cash-info-title' and contains(text(),'Số dư hiện tại')]//following-sibling::div[@class='cash-info-amount']    # label gia tri so du hien tai tab thanh toan kma
