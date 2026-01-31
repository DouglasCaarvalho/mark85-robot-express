*** Settings ***
Documentation        #ações do companente de notificações

library     Browser

*** Keywords ***
Notice should be
    [Arguments]       ${expected_text}

    ${element}    Set Variable    css=.notice p

    Wait For Elements State    ${element}    visible    5s

    Get Text    ${element}    equal     ${expected_text}