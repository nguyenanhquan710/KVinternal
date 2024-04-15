*** Settings ***
Library           SeleniumLibrary
Library           Collections

*** Keywords ***
Get text elements
    [Arguments]    ${xpath}
    @{locators}    Get web elements    ${xpath}
    ${result}=    Create list
    FOR    ${locator}    IN    @{locators}
        ${text}=    Get text    ${locator}
        Append to list    ${result}    ${text}
    END
    Return from keyword    ${result}
