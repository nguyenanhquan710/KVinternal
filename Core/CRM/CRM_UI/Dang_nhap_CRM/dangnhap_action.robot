*** Settings ***
Library           SeleniumLibrary
Resource          dangnhap_page.robot
Resource          ../../../Share/computation.robot

*** Keywords ***
Dang nhap thanh cong
    [Arguments]    ${username}    ${password}
    input text    ${txt_username}    ${username}
    input text    ${txt_password}    ${password}
    Click button    ${btn_submit}
    Page Should Contain Element    ${title_homepage}    5s
    Neu hien popup contact sap thu hoi thi dong lai
    Sleep    3s

Neu hien popup contact sap thu hoi thi dong lai
    ${status}=    Run Keyword And Return Status    Element should be visible    ${popup_list_contactsapthuhoi}
    Run keyword if    "${status}" == "True"    Click to element    ${btn_khonghienthilai}
