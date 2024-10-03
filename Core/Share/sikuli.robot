*** Settings ***
# Library           SikuliLibrary
Library           SeleniumLibrary

*** Keywords ***
Wait until alert is visible and click button allow
    [Arguments]    ${alert_chrome}    ${btn_allow}
    Add image path    ${CURDIR}\\File.sikuli
    ${status}=    Run Keyword And Return Status    Wait Until Screen Contain    ${alert_chrome}    10
    Run keyword if    "${status}" == "True"    Click    ${btn_allow}
