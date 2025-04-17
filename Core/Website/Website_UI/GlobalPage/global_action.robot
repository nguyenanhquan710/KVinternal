*** Settings ***
Library           SeleniumLibrary
Resource          global_page.robot

*** Keywords ***
kich vao diem cham tren homepage
    Click Element    ${btn_diemcham}
    Select Window    NEW

kich vao nut dang ky
    Click Element    ${btn_dangky_global}

Validate thong tin page Global
    [Arguments]    ${url}
    Location Should Be    ${url}
    Wait Until Element Is Visible    ${tieude_banner_global}
    Sleep    10s
    Scroll Element Into View    ${giai_phap_nganh_hang_global}
    Scroll Element Into View    ${btn_7ngaydungthu}

Validate man dang ky global
    [Arguments]    ${url}
    Location Should Be    ${url}
    Wait Until Element Is Visible    ${tieude_dangky_global}
