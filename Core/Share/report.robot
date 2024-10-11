*** Settings ***
Library           RequestsLibrary
Library           String

*** Keywords ***
send messege to auto space
    [Arguments]    ${body}
    Create Session    my_sesion    https://chat.googleapis.com/v1/spaces
    ${domain}=    Set Variable    /AAAAbCAfQ-k/messages?key=AIzaSyDdI0hCZtE6vySjMm-WEfRq3CPzqKqqsHI&token=A6Ui7YAuxBEEaHW3U5CFSHeXh5CSlOLbWs8feZqv6EE
    #${Body}=    Set Variable    {"text": "Kết quả test lần ${i}: ${\n}- Mobile(>65): ${per_mb} - ${Mobile} ${\n}- Destop(>=90): ${per_des} - ${destop}"}
    ${data}=    Encode String To Bytes    ${body}    UTF-8
    ${response}=    POST on Session    my_sesion    ${domain}    data=${data}
    Log    ${response.json()}
