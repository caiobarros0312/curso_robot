*** Settings ***
Resource    ../main.robot


*** Variables ***
${URL}                    http://localhost:3000/
${CAMPO_NOME}             id:form-nome
${CAMPO_CARGO}            id:form-cargo
${CAMPO_IMAGEM}           id:form-imagem
${CAMPO_TIME}             class:lista-suspensa
${BOTAO_CARD}             id:form-botao
@{Selecionar_times}
...    //option[contains(.,'Programação')]
...    //option[contains(.,'Front-End')]
...    //option[contains(.,'Data Science')]
...    //option[contains(.,'Devops')] 
...    //option[contains(.,'UX e Design')]
...    //option[contains(.,'Mobile')]
...    //option[contains(.,'Inovação e Gestão')]

*** Keywords ***

Dado que eu preencha os campos do formulário
    ${Nome}     FakerLibrary.File Name
    ${Cargo}    FakerLibrary.Job
    ${Imagem}   FakerLibrary.Image Url    width=100    height=100
    
    Input Text    ${CAMPO_NOME}      ${Nome}
    Input Text    ${CAMPO_CARGO}     ${Cargo}
    Input Text    ${CAMPO_IMAGEM}    ${Imagem}
    Click Element    ${CAMPO_TIME}
    Click Element    ${Selecionar_times}[0] 

E clique no botão criar card
    Click Element    ${BOTAO_CARD} 

Então devo identificar o card no time esperado
    Element Should Be Visible    class:colaborador

Então identificar 3 cards no time esperado
    FOR    ${i}    IN RANGE    1    3
        Dado que eu preencha os campos do formulário
        E clique no botão criar card
        
    END
    Sleep    10s

Então criar e identificar um card em cada time disponivel
    FOR    ${indice}    ${time}    IN ENUMERATE    @{Selecionar_times}
        Dado que eu preencha os campos do formulário
        Click Element    ${time}
        E clique no botão criar card
        
    END
    Sleep    10s

Dado que eu clique no botão criar card
    Click Element    ${BOTAO_CARD} 

Então sistema deve apresentar mensagem de campo obrigatório
    Element Should Be Visible    id:form-nome-erro
    Element Should Be Visible    id:form-cargo-erro
    Element Should Be Visible    id:form-times-erro