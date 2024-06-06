*** Settings ***
Library           SeleniumLibrary
Resource          dangnhap_page.robot
Resource          ../../../Share/computation.robot
Resource          ../../../Share/sikuli.robot

*** Keywords ***
Dang nhap thanh cong
    [Arguments]    ${username}    ${password}
    SeleniumLibrary.Input Text    ${txt_username}    ${username}
    SeleniumLibrary.Input Text    ${txt_password}    ${password}
    Click button    ${btn_submit}
    Page Should Contain Element    ${title_homepage}    5s
    Neu hien popup contact sap thu hoi thi dong lai
    Wait until alert is visible and click button allow    ${alert_chrome}    ${btn_allow}
    Sleep    3s

Neu hien popup contact sap thu hoi thi dong lai
    ${status}=    Run Keyword And Return Status    Element should be visible    ${popup_list_contactsapthuhoi}
    Run keyword if    "${status}" == "True"    Click to element    ${btn_khonghienthilai}

Lay thong tin user
    [Arguments]    ${user}
    ${username}    Get from dictionary    ${user}    user
    ${password}    Get from dictionary    ${user}    password
    ${fullname}    Get from dictionary    ${user}    fullname
    Return from keyword    ${username}    ${password}    ${fullname}
