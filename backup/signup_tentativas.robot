*** Settings ***    
Documentation        # Cenários de tentativas de cadastro com senha muito curta


Resource    ../resources/base.robot
Test Template    Short password

Test Setup        Start Session
Test Teardown     Take Screenshot

*** Test Cases ***
Não deve logar com senha de 01 digito    1
Não deve logar com senha de 01 digito    12
Não deve logar com senha de 01 digito    123
Não deve logar com senha de 01 digito    1234
Não deve logar com senha de 01 digito    12345

** Keywords ***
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
