# Language: pt

@US-0003 @checkout

Funcionalidade: Tela de cadastro - Checkout
    Como cliente da EBAC-SHOP
    Quero concluir meu cadastro
    Para finalizar minha compra
    
    Contexto:
        Dado que estou na tela de cadastro do checkout
    
    @criterio-1
    Cenário: Cadastro com todos os dados obrigatórios preenchidos
        Quando preencho todos os campos obrigatórios, marcados com asterisco, com dados válidos
        E clico no botão "Finalizar compra"
        Então o cadastro deve ser concluído com sucesso
        E a compra deve ser finalizada
    
    Cenário: Campos obrigatórios devem estar marcados com asterisco
        Então todos os campos obrigatórios devem estar marcados com asterisco
    
    @criterio-2
    Esquema do Cenário: Não permitir e-mail com formato inválido
        Quando preencho todos os campos obrigatórios com dados válidos, exceto o e-mail
        E informo o e-mail "<email>"
        E clico no botão "Finalizar compra"
        Então o cadastro não deve ser concluído
        E o sistema deve exibir uma mensagem de erro para o campo e-mail
    
        Exemplos:
        | email              | motivo              |
        | joao.ebac.com.br   | sem arroba          |
        | joao@              | sem domínio         |
        | @ebac.com.br       | sem nome de usuário |
        | joao@ebac          | domínio incompleto  |

    @criterio-3
    Cenário: Tentar cadastrar com todos os campos vazios
        Quando deixo todos os campos vazios
        E clico no botão "Finalizar compra"
        Então o cadastro não deve ser concluído
        E o sistema deve exibir uma mensagem de alerta

    Cenário: Tentar cadastrar com um campo obrigatório vazio
        Quando preencho todos os campos obrigatórios, exceto o campo "<campo>"
        E clico no botão "Finalizar compra"
        Então o cadastro não deve ser concluído
        E o sistema deve exibir uma mensagem de alerta para o campo "<campo>"
    
        Exemplos:
        | campo     |
        | nome      |
        | sobrenome |
        | endereço  |
        | cidade    |
        | CEP       |
        | telefone  |
        | e-mail    |
