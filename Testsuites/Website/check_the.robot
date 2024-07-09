*** Settings ***
Library    SeleniumLibrary
Library    Selenium2Library
Library    String
Suite Setup    Init test environment    ${env}
Test Setup        Before test giao dien
Suite Teardown    After test giao dien
Resource          ../../Config/EnvWebsite/envi.robot

*** Keywords ***

*** Test Cases ***
Check the
     # Open Browser    ${url}    chrome
     # Maximize Browser Window
     Page Should Contain element     //meta[@name="facebook-domain-verification"]
     Page Should Contain element     //meta[@name="robots"]
     Page Should Contain element     //meta[@name ="description" and @content="Hơn 300.000 cửa hàng đang sử dụng phần mềm quản lý bán hàng KiotViet để quản lý hằng ngày, Giao diện Đơn giản, Dễ dùng, Tiết kiệm chi phí, Dùng Thử Miễn Phí Ngay"]
     Page Should Contain Element     //meta[@name="keywords"]
     Page Should Contain Element     //meta[@property="og:type" and @content="website"]
     Page Should Contain Element     //meta[@property="og:title" and @content="KiotViet - Phần mềm quản lý bán hàng Phổ Biến Nhất"]
     Page Should Contain Element     //meta[@property="og:description"]
     Page Should Contain Element     //meta[@property="og:image"]
     page Should Contain Element     //meta[@property="og:image:alt"]
     Page Should Contain Element     //meta[@property="og:url"]
     Page Should Contain Element     //meta[@property="fb:admins"]
     Page Should Contain Element     //meta[@property="fb:app_id"]
     Page Should Contain Element     //meta[@property="article:publisher"]
     Page Should Contain Element     //meta[@property="fb:pages"]
     Page Should Contain Element     //meta[@name="p:domain_verify"]
     Page Should Contain Element     //h1[@class="banner-title-main"]
     Wait Until Page Contains Element     //script[@src="https://connect.facebook.net/en_US/fbevents.js"]
     Page Should Contain Element     //script[@src="https://connect.facebook.net/en_US/fbevents.js"]
     Wait Until Page Contains Element     //script[contains(text(),"fbevents.js")]
     Page Should Contain Element     //script[contains(text(),"fbevents.js")]
     Page Should Contain Element     //noscript[contains(text(),"id=802499489845875&ev=PageView&noscript=1")]
     Page Should Contain Element     //noscript[contains(text(),"ev=PixelInitialized")]
     Page Should Contain Element     //noscript[contains(text(), "id=GTM-MW6G4XL")]
     Page Should Contain Element     //script[@src="https://www.googletagmanager.com/gtm.js?id=GTM-MW6G4XL"]
     Page Should Contain Element     //script[contains(text(),"https://analytics.tiktok.com/i18n/pixel/events.js")]
     Wait Until Page Contains Element     //script[@src="https://wchat.freshchat.com/js/widget.js"]
     Page Should Contain Element     //script[@src="https://wchat.freshchat.com/js/widget.js"]
     Sleep    1s
     Wait Until Page Contains Element     //script[@src="https://s.eclick.vn/delivery/retargeting.js"]
     Page Should Contain Element     //script[@src="https://s.eclick.vn/delivery/retargeting.js"]
     Wait Until Page Contains Element     //script[@src="https://static.hotjar.com/c/hotjar-563959.js?sv=5"]
     Page Should Contain Element    //script[@src="https://static.hotjar.com/c/hotjar-563959.js?sv=5"]
     # Close Browser
