*** Settings ***
Library           String
Library           StringFormat
Library           DateTime
Library           Collections
Library           SeleniumLibrary
Library           JSONLibrary

*** Keywords ***
Click To Element
    [Arguments]    ${locator}
    SeleniumLibrary.wait until element is visible    ${locator}    10s
    SeleniumLibrary.click element    ${locator}

Sendkey To Element
    [Arguments]    ${locator}    ${value}
    wait until element is visible    ${locator}    5s
    press keys    ${locator}    CTRL+a+BACKSPACE
    SeleniumLibrary.Input Text    ${locator}    ${value}

Multiplication
    [Arguments]    ${num1}    ${num2}
    [Timeout]    15 seconds
    ${num1}    Convert To Number    ${num1}    #sl
    ${num2}    Convert To Number    ${num2}    #gia
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x*y    namespace=${result_ns}
    Return From Keyword    ${result}

Assert Equals Number
    [Arguments]    ${num1}    ${num2}
    [Timeout]    15 seconds
    ${num1}    Convert Any To Number    ${num1}
    ${num2}    Convert Any To Number    ${num2}
    Should Be Equal As Numbers    ${num1}    ${num2}

Sum
    [Arguments]    ${num1}    ${num2}
    ${num1}    Convert To Number    ${num1}
    ${num2}    Convert To Number    ${num2}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x+y    namespace=${result_ns}
    Return From Keyword    ${result}

Convert Any To Number
    [Arguments]    ${param}
    ${param_type}    Evaluate    type($param).__name__
    ${param}=    Run Keyword If    '${param_type}' == 'unicode'    Convert To String    ${param}
    ${value}=    Run Keyword If    '${param_type}' == 'str' or '${param_type}' == 'unicode'    Replace String    ${param}    ,    ${EMPTY}
    ...    ELSE    Set Variable    ${param}
    ${value}    Convert To Number    ${value}
    Return From Keyword    ${value}

Minus
    [Arguments]    ${num1}    ${num2}
    ${num1}    Convert To Number    ${num1}
    ${num2}    Convert To Number    ${num2}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x-y    namespace=${result_ns}
    Return From Keyword    ${result}

Replace floating point
    [Arguments]    ${dec}
    ${dec}    Convert To String    ${dec}
    ${dec}    Replace String    ${dec}    đ    ${EMPTY}
    Return From Keyword    ${dec}

Sum values in list
    [Arguments]    ${list_values}
    ${indext_to_sum}    Set Variable    -1
    ${result_sum}    Set Variable    0
    FOR    ${item}    IN    @{list_values}
    ${indext_to_sum}    Evaluate    ${indext_to_sum} + 1
    ${item}    Get From List    ${list_values}    ${indext_to_sum}
    ${result_sum}    Sum    ${result_sum}    ${item}
    Return From Keyword    ${result_sum}

SeleniumLibrary.Get Text and convert to number
    [Arguments]    ${location}
    ${get_text}    SeleniumLibrary.Get Text    ${location}
    ${get_text}    Replace String    ${get_text}    ,    ${EMPTY}
    ${number}    Convert To Number    ${get_text}
    Return From Keyword    ${number}

Convert price to number
    [Arguments]    ${locator}
    ${price_number}    SeleniumLibrary.Get Text    ${locator}
    ${mystring}    remove string    ${price_number}    ,    đ    ${EMPTY}
    ${real_price}    convert to number    ${mystring}
    Return from keyword    ${real_price}

Divide
    [Arguments]    ${num1}    ${num2}
    ${num1}    Convert To Number    ${num1}
    ${num2}    Convert To Number    ${num2}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x/y    namespace=${result_ns}
    Return From Keyword    ${result}

Generate code automatically
    [Arguments]    ${prefix_code}
    ${hex} =    Generate Random String    6    [NUMBERS]abcdef
    ${code}    Catenate    SEPARATOR=    ${prefix_code}    ${hex}
    Return From Keyword    ${code}

Multiplication and round
    [Arguments]    ${num1}    ${num2}
    [Timeout]    15 seconds
    ${num1}    Convert To Number    ${num1}    #sl
    ${num2}    Convert To Number    ${num2}    #gia
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result_bf_replace}    Evaluate    x*y    namespace=${result_ns}
    ${result}    Convert To Number    ${result_bf_replace}    0
    Return From Keyword    ${result}

Get Price
    [Arguments]    ${location}
    ${get_text}    SeleniumLibrary.Get Text    ${location}
    ${get_text}    Replace String    ${get_text}    Tặng    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    ,    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    đ    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    .    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    \n    ${EMPTY}
    Return From Keyword    ${get_text}

Get value from data set
    [Arguments]    ${data}    ${json_path}
    ${json}    convert string to json    ${data}
    ${get_raw_data}    Get Value From Json    ${json}    ${json_path}
    ${result} =    Evaluate    $get_raw_data[0] if $get_raw_data else 0
    ${result} =    Evaluate    $result or 0
    Return From Keyword    ${result}

Get price from string
    [Arguments]    ${get_text}
    ${get_text}    Replace String    ${get_text}    đ    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    \n    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    .    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    ,    ${EMPTY}
    ${get_text}    Replace String    ${get_text}    ${SPACE}    ${EMPTY}
    Return From Keyword    ${get_text}

Random name
    ${time}    Get current date    result_format=%Y%m%d%H%M%S%f    exclude_millis=False
    ${name}    Catenate    SEPARATOR=    test    ${time}
    Return from keyword    ${name}

Random phone
    ${pre}    Set variable    +855091
    ${random}    Generate Random String    6    [NUMBERS]
    ${number}    Set variable    ${pre}${random}
    Return from keyword    ${number}

divide to get intergral part
    [Arguments]    ${num1}    ${num2}
    ${num1}    Convert To Number    ${num1}
    ${num2}    Convert To Number    ${num2}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x//y    namespace=${result_ns}
    Return From Keyword    ${result}

divide to get the remainder
    [Arguments]    ${num1}    ${num2}
    ${num1}    Convert To Number    ${num1}
    ${num2}    Convert To Number    ${num2}
    ${result_ns}    Create Dictionary    x=${num1}    y=${num2}
    ${result}    Evaluate    x%y    namespace=${result_ns}
    Return From Keyword    ${result}
