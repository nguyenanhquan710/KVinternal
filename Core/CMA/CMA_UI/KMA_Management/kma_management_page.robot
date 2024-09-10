*** Variables ***
${iframe_kma}     //*[@id='iframe-kma']    # iframe kma tren retail
${package_name_cma_retail}    //*[@class='package-sale-text' and contains(text(),'{0}')]    # ten goi trang kma tren retail
${package_thoihan_cma_retail}    //*[@class='package-sale-txt d-flex flex-column']    # thoi han cua goi hop dong cma retail
${package_chietkhau_cma_retail}    //*[@class='package-sale-parcel-name']    # chiet khau cua goi o cma retail
${package_giasaugiamgia_cma_retail}    //*[@class='package-sale-price-new']    # gia sau giam gia cua goi hop dong o cma retail
${package_giatruocgiamgia_cma_retail}    //*[@class='package-sale-price-old']    # gia truoc giam gia cua goi hop dong o cma retail
${package_name_current_cma_retail}    //*[contains(@class,'package-introduce-name text-uppercase bg-introduce-name')]    # package name hien tai cua gian hang retail
