*** Settings ***
Suite Setup       Init test environment    ${env}
Test Setup        Before test giao dien kiotviet    #Suite Teardown    After test giao dien
Test Teardown     After test giao dien
Test Template
Library           SeleniumLibrary
Library           String
Resource          ../../Config/EnvWebsite/envi.robot
Resource          ../../Core/Website/Website_UI/GlobalPage/global_action.robot

*** Test Cases ***
Kiem_tra_diem_cham
    [Tags]    smoke    system    live
    [Template]    kiem tra diem cham den page global
    ${GLOBAL_URL}

*** Keywords ***
kiem tra diem cham den page global
    [Arguments]    ${url}
    kich vao diem cham tren homepage
    Validate thong tin page Global    ${url}
    sleep    5s
    kich vao nut dang ky
    Validate man dang ky global    ${url}
    Sleep    5s
