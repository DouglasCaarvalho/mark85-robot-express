*** Settings ***
Documentation        #Elementos e Ações da pagina de cadastro

Library        Browser
Resource       ../env.resource


*** Keywords ***

# vai para page.
Go to signup page
    Go To    ${BASE_URL}/signup
    
    # Checkpoint.
    Wait For Elements State        css=h1       visible        5
    Get Text                       css=h1       equal          Faça seu cadastro

# Preenchendo e Submetendo o formulario.
Submit signup form
    [Arguments]        ${user}
    
    Fill Text    css=input[name=name]            ${user}[name]
    Fill Text    css=input[name=email]           ${user}[email]
    Fill Text    css=input[name=password]        ${user}[password]

    Click        css=button[type="submit"] >> text=Cadastrar

 # Validação.
# Notice should be
#     [Arguments]        ${expected_text}

#     Wait For Elements State        css=.notice p    visible        5
#     Get Text                       css=.notice p    equal          ${expected_text} 
#     ...    #Boas vindas ao Mark85, o seu gerenciador de tarefas.


# Alert should be 
#     [Arguments]    ${expected_text}

#     Wait For Elements State    
#     ...    css=.alerta-error >> text=${expected_text}
#     ...    visible    5
