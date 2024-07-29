*** Settings ***
Suite Setup       Init test environment doanhthu    ${env}
Test Teardown
Library           SeleniumLibrary
Library           RequestsLibrary
Library           Process
Resource          ../../Core/Doanhthu/Doanhthu_UI/dashboard_page.robot
Resource          ../../Core/Doanhthu/Doanhthu_UI/dashboard_action.robot
Resource          ../../Config/EnvDoanhthu/envi_doanhthu.robot

*** Test Cases ***
Dangnhap3
    [Tags]    doanhthu
    [Template]    Dang nhap va vao dashboard
    kms_kvcrm_test_03@kiotviet.com    Kiotviet@123    DSD    5
