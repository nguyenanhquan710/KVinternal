*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien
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

*** Test Cases ***
DK GG capcha V3
    [Template]    Dang ky GG capcha V3
    Cambodia    Kandal

*** Keywords ***
Dang ky GG capcha V3
    [Arguments]    ${quoc_gia}    ${khu_vuc}
    Click button dang ky de den trang dang ky
    ${fullname}    ${phone}    Nhap thong tin dang ky    ${quoc_gia}    ${khu_vuc}
    sleep    3s
    ${score_limit}    ${score}    ${captcha_code}    Xac minh co phai robot
    In thong tin dang ky    ${fullname}    ${phone}    ${score}    ${score_limit}    ${captcha_code}
