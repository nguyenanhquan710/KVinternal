*** Settings ***
Library           SeleniumLibrary
Resource          contact_page.robot

*** Keywords ***
Tim kiem contact theo ho ten khach hang
    [Arguments]    ${hoten_kh}
    SeleniumLibrary.Input Text    ${input_hoten}    ${hoten_kh}
    Click element    ${btn_search}
    Sleep    5s
    Click element    ${contact_mau}
