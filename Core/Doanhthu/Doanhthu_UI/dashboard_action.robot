*** Settings ***
Library           SeleniumLibrary
Resource          ../../CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource          ../../CRM/CRM_UI/Dang_nhap_CRM/dangnhap_page.robot
Resource          dashboard_page.robot

*** Keywords ***
Dang nhap va vao dashboard
    [Arguments]    ${googleuser}    ${googlepass}    ${passphrase}    ${role}    ${j}
    FOR    ${i}    IN RANGE    ${j}
        open browser    ${DOANHTHU_URL}    Chrome
        Maximize Browser Window
        sleep    2s
        Dang nhap live    ${googleuser}    ${googlepass}    ${passphrase}    ${role}
        Wait until element is visible    ${icon_home_dt}    10s
        Close browser
    END
