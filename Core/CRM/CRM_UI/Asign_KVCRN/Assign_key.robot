*** Settings ***
Library           SeleniumLibrary
Resource          Asign_variable.robot

*** Keywords ***
Thuc hien assign
    [Arguments]    ${sua_gi}    ${tab}    ${assing_to}
    FOR    ${i}    IN RANGE    9000
        Sleep    3s
        ${check1}=    Run keyword And Return status    Element Should Be Visible    ${tontai_recode}
        Exit For Loop If    "${check1}" == "True"
        Sleep    5s
        Click element    ${check_box}
        Click element    ${action}
        Click element    ${sua_gi}
        wait until element is visible    ${tab}
        Click element    ${tab}
        Click element    ${ng_xl}
        # Sleep    3s
        wait until element is visible    ${search_ngxl}
        SeleniumLibrary.input Text    ${search_ngxl}    ${assing_to}
        wait until element is visible    ${chon_ngxl}
        Click element    ${chon_ngxl}
        click button    ${save}
        Sleep    10s
        Reload Page
    END

Changes assign lead
    [Arguments]    ${lead_to}
    Sleep    3s
    Click element    ${click_loc}
    Click element    ${Loc_lead}
    Thuc hien assign    ${edit_lead}    ${thong_tin_khac}    ${lead_to}

Changes assign contact
    [Arguments]    ${contact_to}
    Sleep    3s
    Click element    ${click_loc}
    Click element    ${loc_contact}
    Thuc hien assign    ${edit_contact}    ${thong_tin_khac}    ${contact_to}

Changes assign opt
    [Arguments]    ${opt_to}
    Sleep    3s
    Click element    ${click_loc}
    Click element    ${loc_opt}
    Thuc hien assign    ${edit_opt}    ${thong_tin_CSKH}    ${opt_to}
