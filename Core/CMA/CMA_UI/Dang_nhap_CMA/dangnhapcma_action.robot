*** Settings ***
Library           SeleniumLibrary
Library           StringFormat
Resource          dangnhapcma_page.robot
Resource          ../../../Share/sikuli.robot

*** Keywords ***
dang nhap cma retail
    [Arguments]    ${retailer_code}    ${username}    ${password}
    ${url}    Format String    ${CMA_URL}    ${retailer_code}
    Open browser    ${url}    Chrome
    Maximize Browser Window
    SeleniumLibrary.Input Text    ${txt_username_cma_retail}    ${username}
    SeleniumLibrary.Input Text    ${txt_password_cma_retail}    ${password}
    Click button    ${btn_quanly_cma_retail}
    sleep    5s
    Wait until element is visible    ${title_tongquan_cma_retail}    10s
    #Wait until alert is visible and click button allow    ${alert_chrome}    ${btn_allow}

dang nhap keivi cma
    [Arguments]    ${retailer_code}    ${username}    ${password}
    ${url}    Format String    ${KEIVI_CMA_URL}    ${retailer_code}
    Open browser    ${url}    Chrome
    Maximize Browser Window
    SeleniumLibrary.Input Text    ${txt_username_cma_retail}    ${username}
    SeleniumLibrary.Input Text    ${txt_password_cma_retail}    ${password}
    Click button    ${btn_quanly_cma_retail}
    sleep    5s
    Wait until element is visible    ${title_dashboard_cma_keivi}    10s
