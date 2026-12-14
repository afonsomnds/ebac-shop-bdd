# Language: pt

@US-0002 @login

Funcionalidade: Login na plataforma
    Como cliente da EBAC-SHOP
    Quero fazer o login (autenticação) na plataforma
    Para visualizar meus pedidos

    Contexto:
        Dado que estou na página de login da EBAC-SHOP

    @criterio-1
    Cenário: Login com dados válidos
        Quando informo o usuário "cliente@ebac.com.br"
        E informo a senha "Senha@123"
        E clico no botão "Login"
        Então devo ser direcionado para a tela de checkout
    
    @criterio-2
    Cenário: Login com dados inválidos
        Quando informo o usuário "<usuario>"
        E informo a senha "<senha>"
        E clico no botão "Login"
        Então devo permanecer na página de login
        E devo ver a mensagem de alerta "Usuário ou senha inválidos"

        Exemplos:
            | descricao                 | usuario              | senha       |
            | usuário inválido          | invalido@ebac.com.br | 123456      |
            | senha inválida            | cliente@ebac.com.br  | 123456      |
            | usuário e senha inválidos | invalido@ebac.com.br | 123456      |
            | usuário vazio             |                      | Senha@123   |
            | senha vazia               | cliente@ebac.com.br  |             |

