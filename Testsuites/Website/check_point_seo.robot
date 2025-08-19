*** Settings ***
Library           SeleniumLibrary
Library           Builtln
Library           RequestsLibrary
Library           JSONLibrary
Library           String
Resource          ../../Core/Website/Website_UI/PageSpeed/Pagespeed_home.robot

*** Test Cases ***
Check seo
    #Repeat Keyword    10min    Check point seo
    Check point seo

Checkpointseo
    [Tags]    live    system
    [Template]    check seo point
    www.kiotviet.vn    50    80

*** Keywords ***
Check point seo
    FOR    ${i}    IN RANGE    1    6
    Open browser    ${url}    chrome
    Maximize browser window
    input Text    ${nhap_url}    https://www.kiotviet.vn/
    click button    ${Phan_tich}
    Sleep    1min
    Wait Until Element Is visible    ${point_mb}    1min
    ${per_mb}=    getText    ${point_mb}
    ${Mobile}=    Run keyword if    ${per_mb} > 65    set Variable    Pass
    ...    ELSE    set Variable    Fail
    Click button    ${Button_des}
    Wait Until element is visible    ${point_destop}    30s
    ${per_des}=    getText    ${point_destop}
    ${destop}=    Run keyword if    ${per_des} >= 90    set Variable    Pass
    ...    ELSE    set Variable    Fail
    Create Session    my_sesion    ${host}
    ${domain}=    Set Variable    ?key=${key}&token=${token}
    ${Body}=    Set Variable    {"text": "Kết quả test lần ${i}: ${\n}- Mobile(>65): ${per_mb} - ${Mobile} ${\n}- Destop(>=90): ${per_des} - ${destop}"}
    ${data}=    Encode String To Bytes    ${Body}    UTF-8
    ${response}=    POST on Session    my_sesion    ${domain}    data=${data}
    Close Browser
    Sleep    30min

Check seo point
    [Arguments]    ${url_kt}    ${mobile_point}    ${desktop_point}
    ${chrome options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys
    Call Method    ${chrome options}    add_argument    --headless
    Call Method    ${chrome options}    add_argument    --window-size\=1920,1080
    Call Method    ${chrome options}    add_argument    --start-maximized
    Open browser    ${url}    chrome    options=${chrome options}
#    Maximize browser window
    input Text    ${nhap_url}    ${url_kt}
    click button    ${Phan_tich}
    Sleep    1min
    Wait Until Element Is visible    ${point_mb}    1min
    ${per_mb}=    getText    ${point_mb}
    log    ${per_mb}
    Run keyword And Continue On Failure    Should Be True    ${per_mb} >= ${mobile_point}
    Click button    ${Button_des}
    Wait Until element is visible    ${point_destop}    30s
    ${per_des}=    getText    ${point_destop}
    log    ${per_des}
    Run keyword And Continue On Failure    Should Be True    ${per_des} >= ${desktop_point}
    Close Browser
