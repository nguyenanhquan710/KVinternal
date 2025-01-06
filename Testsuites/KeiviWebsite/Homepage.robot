*** Settings ***
Suite Setup       Init test environment keivi website    ${env}
Suite Teardown    SeleniumLibrary.Close all browsers
Library           SeleniumLibrary
Resource          ../../Config/EnvKeiviWebsite/env_keiviwebsite.robot
Resource          ../../Core/KeiviWebsite/Keiviwebsite_UI/KeiviHomePage/keivihomepage_page.robot

*** Test Cases ***
ChecktheSEO
    [Setup]    Before test giao dien keivi website
    [Teardown]    After test giao dien keivi website
