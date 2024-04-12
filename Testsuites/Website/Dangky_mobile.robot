*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien mobile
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
DK GG capcha V3 mobile
    [Tags]    login
    [Template]    Dang ky GG capcha V3 mobile
    Cambodia    Kandal

*** Keywords ***
Dang ky GG capcha V3 mobile
    [Arguments]    ${quoc_gia}    ${khu_vuc}
    Click button dung thu mien phi
    ${fullname}    ${phone}    Nhap thong tin dang ky mobile    ${quoc_gia}    ${khu_vuc}
    sleep    3s
    ${score_limit}    ${score}    ${captcha_code}    Xac minh co phai robot mobile
    #In thong tin dang ky    ${fullname}    ${phone}    ${score}    ${score_limit}    ${captcha_code}
