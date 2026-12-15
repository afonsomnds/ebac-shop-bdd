# language: pt

@US-0002 @login

Funcionalidade: Login na plataforma
    Como cliente da EBAC-SHOP
    Quero fazer o login (autenticação) na plataforma
    Para visualizar meus pedidos

    Contexto:
        Dado que estou na página de login da EBAC-SHOP

    @criterio-1
    Cenário: Login com dados válidos
        Quando faço login com o usuário "cliente@ebac.com.br" e a senha "Senha@123"
        Então devo ser direcionado para a tela de checkout

    @criterio-2
    Esquema do Cenário: Login com dados inválidos
        Quando faço login com o usuário <usuário> e a senha <senha>
        Então devo ver a mensagem de alerta "Usuário ou senha inválidos"

        Exemplos:
            | usuário              | senha     |
            | invalido@ebac.com.br | Senha@123 |
            | cliente@ebac.com.br  | 123456    |
            | invalido@ebac.com.br | 123456    |
            |                      | Senha@123 |
            | cliente@ebac.com.br  |           |
