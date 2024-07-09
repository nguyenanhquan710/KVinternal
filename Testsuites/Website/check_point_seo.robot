*** Settings ***
Library    SeleniumLibrary
Library    Selenium2Library
Library    Builtln
Library    request
Library    JSON
Library    RequestsLibrary
Library    JSONLibrary
Library    String
Resource    ../../Core/Website/Website_UI/PageSpeed/Pagespeed_home.robot


*** Keywords ***
Check point seo
     :FOR    ${i}    IN Range    1    6
     \    Open browser    ${url}    chrome
     \    Maximize browser window
     \    input Text    ${nhap_url}    https://www.kiotviet.vn/
     \    click button    ${Phan_tich}
     \    Sleep    1min
     \    Wait Until Element Is visible    ${point_mb}    1min
     \    ${per_mb}=    getText    ${point_mb}
     \    ${Mobile}=    Run keyword if    ${per_mb} > 65    set Variable    Pass
     \    ...           ELSE    set Variable    Fail
     \    Click button    ${Button_des}
     \    Wait Until element is visible    ${point_destop}   30s
     \    ${per_des}=    getText    ${point_destop}
     \    ${destop}=    Run keyword if    ${per_des} >= 90    set Variable    Pass
     \    ...           ELSE    set Variable    Fail
     \    Create Session    my_sesion    ${host}
     \    ${domain}=    Set Variable    ?key=${key}&token=${token}
     \    ${Body}=     Set Variable    {"text": "Kết quả test lần ${i}: ${\n}- Mobile(>65): ${per_mb} - ${Mobile} ${\n}- Destop(>=90): ${per_des} - ${destop}"}
     \    ${data}=    Encode String To Bytes	    ${Body}    UTF-8
     \    ${response}=    POST on Session  my_sesion  ${domain}    data=${data}
     \    Close Browser
     \    Sleep    30min
*** Test Cases ***
Check seo
    #Repeat Keyword    10min    Check point seo
    Check point seo
