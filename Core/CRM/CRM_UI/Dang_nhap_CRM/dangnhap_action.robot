*** Settings ***
Library           SeleniumLibrary
Resource          dangnhap_page.robot
Resource          ../../../Share/computation.robot
Resource          ../../../Share/sikuli.robot
Library           Process

*** Keywords ***
Dang nhap thanh cong
    [Arguments]    ${username}    ${password}    ${passphrase}    ${role}
    Run keyword if    '${env}'=='live'    Dang nhap live    ${username}    ${password}    ${passphrase}    ${role}
    ...    ELSE    Dang nhap    ${username}    ${password}
    Neu hien popup contact sap thu hoi thi dong lai
    Wait until alert is visible and click button allow    ${alert_chrome}    ${btn_allow}
    Sleep    3s

Neu hien popup contact sap thu hoi thi dong lai
    ${status}=    Run Keyword And Return Status    Element should be visible    ${popup_list_contactsapthuhoi}
    Run keyword if    "${status}" == "True"    Click to element    ${btn_khonghienthilai}

Lay thong tin user
    [Arguments]    ${user}
    ${username}    Get from dictionary    ${user}    user
    ${password}    Get from dictionary    ${user}    password
    ${fullname}    Get from dictionary    ${user}    fullname
    ${passphrase}    Get from dictionary    ${user}    passphrase
    Return from keyword    ${username}    ${password}    ${passphrase}    ${fullname}

Dang nhap live
    [Arguments]    ${googleuser}    ${googlepass}    ${passphrase}    ${role}
    SeleniumLibrary.Select Frame    ${iframe_login_google}
    Click to element    ${btn_login_google}
    SeleniumLibrary.Select window    New
    SeleniumLibrary.wait until element is visible    ${txt_email_login_google}    5s
    SeleniumLibrary.input text    ${txt_email_login_google}    ${googleuser}
    Click to element    ${btn_next_login_google}
    Wait until element is visible    ${txt_password_login_google}
    SeleniumLibrary.Input text    ${txt_password_login_google}    ${googlepass}
    Click to element    ${btn_next_login_google}
    Sleep    5s
    SeleniumLibrary.Execute javascript    window.scrollTo(0,500)
    ${status}=    Run Keyword And Return Status    Element should be visible    ${txt_verify_code}    10s
    ${status2}=    Run Keyword And Return Status    Element should be visible    ${lbl_get_verify_code}    10s
    ${status3}=    Run Keyword And Return Status    Element should be visible    ${lt_try_another_way}    10s
    Run keyword if    "${status}" == "True"    Dien verify code va dang nhap    ${googleuser}    ${passphrase}    ${role}
    ...    ELSE IF    "${status3}"=="True"    Try another way va dang nhap    ${googleuser}    ${passphrase}    ${role}
    ...    ELSE IF    "${status2}"=="True"    Chon dien verify code va dang nhap    ${googleuser}    ${passphrase}    ${role}
    Sleep    5s
    SeleniumLibrary.Select window    Main
    Sleep    20s

Dang nhap
    [Arguments]    ${username}    ${password}
    SeleniumLibrary.Input Text    ${txt_username}    ${username}
    SeleniumLibrary.Input Text    ${txt_password}    ${password}
    Click button    ${btn_submit}
    Page Should Contain Element    ${title_homepage}    5s

Dien verify code va dang nhap
    [Arguments]    ${googleuser}    ${passphrase}    ${role}
    ${result}=    Run Process    echo ${passphrase} | authenticator --data Auth\\${role} generate --refresh once    shell=TRUE
    log    ${result.stdout}
    ${match}    Get Regexp Matches    ${result.stdout}    ${googleuser}: ([\\d]{6})    1
    Log    ${match}[0]
    ${ver_code}    Set variable    ${match}[0]
    SeleniumLibrary.Input text    ${txt_verify_code}    ${ver_code}
    Click to element    ${btn_next_login_google}
    sleep    5s

Try another way va dang nhap
    [Arguments]    ${googleuser}    ${passphrase}    ${role}
    Scroll element into view    ${lt_try_another_way}
    #sleep    5s
    Click to element    ${lt_try_another_way}
    #sleep    5s
    Click to element    ${lbl_get_verify_code}
    Wait until element is visible    ${txt_verify_code}    10s
    ${result}=    Run Process    echo ${passphrase} | authenticator --data Auth\\${role} generate --refresh once    shell=TRUE
    Log    ${result.stdout}
    ${match}    Get Regexp Matches    ${result.stdout}    ${googleuser}: ([\\d]{6})    1
    Log    ${match}[0]
    ${ver_code}    Set variable    ${match}[0]
    SeleniumLibrary.Input text    ${txt_verify_code}    ${ver_code}
    Click to element    ${btn_next_login_google}
    sleep    5s

Chon dien verify code va dang nhap
    [Arguments]    ${googleuser}    ${passphrase}    ${role}
    Click to element    ${lbl_get_verify_code}
    ${result}=    Run Process    echo ${passphrase} | authenticator --data Auth\\${role} generate --refresh once    shell=TRUE
    Log    ${result.stdout}
    ${match}    Get Regexp Matches    ${result.stdout}    ${googleuser}: ([\\d]{6})    1
    Log    ${match}[0]
    ${ver_code}    Set variable    ${match}[0]
    SeleniumLibrary.Input text    ${txt_verify_code}    ${ver_code}
    Click to element    ${btn_next_login_google}
    sleep    5s
