*** Settings ***
Documentation            # Cenarios de login do usuário

Resource    ../resources/base.resource

Library    Collections


Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Deve poder logar com um usuário pré-cadastrado
    [Tags]     Login


    ${user}    Create Dictionary
    ...        name=Douglas Carvalho
    ...        email=douglas@hotmail.com
    ...        password=123456

    Remove user from database    ${user}[email]

    Insert user from database    ${user}


    Submit login form                    ${user}
    user should be logger in             ${user}[name]

Não deve poder logar com senha invalida
    
    [Tags]    inv_login

    ${user}    Create Dictionary
    ...        name=Douglas Carvalho
    ...        email=douglas@hotmail.com
    ...        password=123456

    Remove user from database    ${user}[email]
    Insert user from database    ${user}

    Set To Dictionary            ${user}    password    abc123

    Submit login form            ${user}
    
    Notice should be    Ocorreu um erro ao fazer login, verifique suas credenciais.

