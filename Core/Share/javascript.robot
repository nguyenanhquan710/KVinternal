*** Settings ***
Library           SeleniumLibrary
Library           StringFormat

*** Variables ***
${mes_click}      document.evaluate("{0}", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()

*** Keywords ***
Click Element JS
    [Arguments]    ${xpathElement}
    [Timeout]    15 seconds
    ${xpath}    Format String    ${mes_click}    ${xpathElement}
    Execute Javascript    ${xpath}
