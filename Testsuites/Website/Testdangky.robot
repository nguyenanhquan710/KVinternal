*** Settings ***
Suite Setup       Init test environment    ${env}
Suite Teardown    Close all browsers
Test Setup
Library           RequestsLibrary
Library           SeleniumLibrary
Library           Collections
Library           OperatingSystem
Resource          ../../Core/Website/Website_API/api_access.robot
Resource          ../../Config/EnvWebsite/envi.robot
Resource          ../../Core/Share/list_dictionary.robot
Resource          ../../Core/Website/Website_UI/Dang_ky/dangky_action.robot
Library           DateTime
Library           String
Resource          ../../Core/Share/report.robot

*** Test Cases ***
Dangky
    [Tags]    website
    [Template]    Test chay dang ky
    1    Thời trang
    [Teardown]

Dangky0
    [Tags]    CHT
    [Setup]
    [Template]    Test chay dang ky 0
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang
    Thời trang

*** Keywords ***
Test chay dang ky
    [Arguments]    ${j}    ${category_name}
    FOR    ${i}    IN RANGE    ${j}
        Before test giao dien
        Click button dang ky de den trang dang ky
        ${fullname}    ${phone}    Nhap thong tin dang ky    Cambodia    Kandal
        sleep    3s
        ${captcha_code}    Xac minh co phai robot
        Tao cua hang    ${category_name}    ${fullname}
        send messege to auto space    {"text":"Họ tên: ${fullname} - ${phone}"}
        Close Browser
    END
    Send messege to auto space    {"text":"i1 = ${i}"}

Test chay dang ky 0
    [Arguments]    ${category_name}
    Before test giao dien
    Click button dang ky de den trang dang ky
    ${fullname}    ${phone}    Nhap thong tin dang ky    Cambodia    Kandal
    sleep    3s
    ${captcha_code}    Xac minh co phai robot
    Tao cua hang    ${category_name}    ${fullname}
    send messege to auto space    {"text":"Họ tên: ${fullname} - ${phone}"}
    Close Browser
