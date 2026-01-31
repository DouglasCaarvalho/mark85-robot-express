*** Settings ***   
Documentation         # Confiugrações da pagina Login 

Library    Browser
Library    String

*** Keywords ***
Submit login form
    [Arguments]        ${user}    

    Fill Text    css=input[placeholder=E-mail]    ${user}[email]
    Fill Text    css=input[placeholder=Senha]    ${user}[password]
    
    Click        css=button[type=submit]


user should be logger in
    [Arguments]        ${name}

    @{separar_nome}    Split String    ${name}

    ${element}        Set Variable    css=header .right small
    
    Wait For Elements State        ${element}
    ...    visible    5


    Get Text    ${element}     equal    Olá, ${separar_nome}[0]


