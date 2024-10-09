*** Settings ***
Library    SeleniumLibrary
# Library    Selenium2Library
Library    Process
Library    OperatingSystem
Library    String
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Dang_nhap_CRM/dangnhap_action.robot
Resource    ${EXECDIR}/Core/CRM/CRM_UI/Asign_KVCRN/Asign_variable.robot
**** Keywords ***
Click module lead
    [Arguments]    ${j}
    FOR    ${i}    IN RANGE    ${j}
        Neu hien popup contact sap thu hoi thi dong lai
        Wait Until element is visible    ${module_lead}
        click element    ${module_lead}
        Page Should Contain Button    ${add_lead}
    END

Click module contact
    [Arguments]    ${j}
    FOR    ${i}    IN RANGE    ${j}
        Wait Until element is visible    ${module_contact}
        click element    ${module_contact}
        Page Should Contain Element    ${bo_loc}
    END

Click module opt
    [Arguments]    ${j}
    FOR    ${i}    IN RANGE    ${j}
        Wait Until element is visible    ${module_opt}
        click element    ${module_opt}
        Page Should Contain Element    ${bo_loc_opt}
    END
