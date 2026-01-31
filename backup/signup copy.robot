*** Settings ***
Documentation        Cenários de testes do cadastro do usuários

Resource    ../resources/base.robot
# Library        FakerLibrary    # Biblioteca (FakerLibrary), possibilita trabalhar com massa de teste dinãmica. 

Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Deve poder cadastrar um novo usuário
    [Tags]    cad
    
    ${user}       Create Dictionary    
    ...    name=Douglas Carvalho    
    ...    email=Douglas@hotmail.com    
    ...    password=pwd123

    # ${name}        Set Variable    Douglas Carvalho
    # ${email}       Set Variable    Douglas@hotmail.com
    # ${password}    Set Variable    pwd123


    # Comando faz uma manipulação no ambiente do banco de dados garantindo que não haja uma massa excessiva.
    Remove user from database    ${user}[email]

    Go to signup page
    Submit signup form    ${user}
    Notice should be      Boas vindas ao Mark85, o seu gerenciador de tarefas.



Não deve permitir cadastro com mesmo email
    [Tags]    dup

    ${user}       Create Dictionary    
    ...    name=Douglas Carvalho    
    ...    email=Douglas@hotmail.com    
    ...    password=pwd123

    # ${name}        Set Variable    Douglas Carvalho
    # ${email}       Set Variable    Douglas@hotmail.com
    # ${password}    Set Variable    pwd123

    # Comando faz uma manipulação no ambiente do banco de dados garantindo que não haja uma massa excessiva.
    Remove user from database        ${user}[email]

    # insere um usuario no banco antes de rodar o teste garantindo assim duplicidade.
    Insert user from database        ${user}  


    Go to signup page
    Submit signup form    ${user}
    Notice should be      Oops! Já existe uma conta com o e-mail informado.


Campos Obrigatórios 
    [Tags]    requerimento

    ${user}    Create Dictionary   
        # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    ...    name=${EMPTY}
    ...    email=${EMPTY}
    ...    password=${EMPTY}

    Go to signup page
    Submit signup form    ${user}

    Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe seu e-email')]
    ...    visible    5
    Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe seu e-email')]
    ...    visible    5
    Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    ...    visible    5

Não deve cadastrar com email incorreto
    [Tags]       inv_email

    ${user}    Create Dictionary    
    ...    name=Charles Xavier    
    ...    email=xavier.com.br    
    ...    password=123456
    

    Go to signup page
    Submit signup form    ${user}

    Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Digite um e-mail válido')]
    ...    visible    5


Não deve cadastrar com senha de 01 digito
    [Tags]    senha_curta
    [Template]   
    Short password    1


    # ${user}    Create Dictionary   
    #     # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    # ...    name=${EMPTY}
    # ...    email=${EMPTY}
    # ...    password=${1}

    # Go to signup page
    # Submit signup form    ${user}

    # Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    # ...    visible    5
Não deve cadastrar com senha de 02 digito
    [Tags]    senha_curta
    [Template]   
    Short password    12

    # ${user}    Create Dictionary   
    #     # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    # ...    name=${EMPTY}
    # ...    email=${EMPTY}
    # ...    password=${12}

    # Go to signup page
    # Submit signup form    ${user}

    # Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    # ...    visible    5
Não deve cadastrar com senha de 03 digito
    [Tags]    senha_curta
    [Template]   
    Short password    123



    # ${user}    Create Dictionary   
    #     # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    # ...    name=${EMPTY}
    # ...    email=${EMPTY}
    # ...    password=${123}

    # Go to signup page
    # Submit signup form    ${user}

    # Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    # ...    visible    5

Não deve cadastrar com senha de 04 digito
    [Tags]    senha_curta
    [Template]   
    Short password    1234

    # ${user}    Create Dictionary   
    #     # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    # ...    name=${EMPTY}
    # ...    email=${EMPTY}
    # ...    password=${1234}

    # Go to signup page
    # Submit signup form    ${user}

    # Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    # ...    visible    5

Não deve cadastrar com senha de 05 digito
    [Tags]    senha_curta
    [Template]   
    Short password    12345

    # ${user}    Create Dictionary   
    #     # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    # ...    name=${EMPTY}
    # ...    email=${EMPTY}
    # ...    password=${12345}

    # Go to signup page
    # Submit signup form    ${user}

    # Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    # ...    visible    5




*** Keywords ***
Short password
    [Arguments]    ${short_pass}

    ${user}    Create Dictionary   
    # VALOR EMPTY O ROBOTACEITA VALORES EM BRANCOS SEM NADA.
    ...    name=Douglas Carvalho
    ...    email=Douglas@hotmail.com
    ...    password=${short_pass}

    Go to signup page
    Submit signup form    ${user}

    Wait For Elements State    xpath=//small[@class='alert-error'][contains(.,'Informe uma senha com pelo menos 6 digitos')]
    ...    visible    5
