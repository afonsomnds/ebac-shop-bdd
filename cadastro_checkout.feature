# language: pt

@US-0003 @checkout

Funcionalidade: Tela de cadastro - Checkout
    Como cliente da EBAC-SHOP
    Quero concluir meu cadastro
    Para finalizar minha compra

    Contexto:
        Dado que estou na tela de cadastro do checkout

    @criterio-1
    Cenário: Cadastro com todos os dados obrigatórios preenchidos
        Quando preencho todos os campos obrigatórios, marcados com asterisco, com dados válidos e finalizo a compra
        Então o cadastro deve ser concluído com sucesso

    @criterio-1
    Cenário: Campos obrigatórios devem estar marcados com asterisco
        Quando verifico os campos do formulário de cadastro
        Então todos os campos obrigatórios devem estar marcados com asterisco

    @criterio-2
    Esquema do Cenário: Não permitir e-mail com formato inválido
        Quando tento finalizar o cadastro com o e-mail <email> e os demais campos obrigatórios válidos
        Então o sistema deve exibir uma mensagem de erro para o campo e-mail

        Exemplos:
            | email            |
            | joao.ebac.com.br |
            | joao@            |
            | @ebac.com.br     |
            | joao@ebac        |

    @criterio-3
    Cenário: Tentar cadastrar com todos os campos vazios
        Quando tento finalizar o cadastro com todos os campos vazios
        Então o sistema deve exibir uma mensagem de alerta

    @criterio-3
    Esquema do Cenário: Tentar cadastrar com um campo obrigatório vazio
        Quando tento finalizar o cadastro sem preencher o campo <campo> e com os demais campos obrigatórios preenchidos
        Então o sistema deve exibir uma mensagem de alerta para o campo <campo>

        Exemplos:
            | campo     |
            | nome      |
            | sobrenome |
            | endereço  |
            | cidade    |
            | CEP       |
            | telefone  |
            | e-mail    |
