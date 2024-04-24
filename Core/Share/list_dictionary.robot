*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
SeleniumLibrary.Get Text elements
    [Arguments]    ${xpath}
    @{locators}    Get web elements    ${xpath}
    ${result}=    Create list
    FOR    ${locator}    IN    @{locators}
        ${text}=    SeleniumLibrary.Get Text    ${locator}
        Append to list    ${result}    ${text}
    END
    Return from keyword    ${result}
