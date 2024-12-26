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
Dangnhap1
    [Tags]    doanhthu
    [Template]    Dang nhap va vao dashboard
    kms_kvcrm_test_02@kiotviet.com    Kiotviet@134!    Kiotviet@125!    Sale    1
