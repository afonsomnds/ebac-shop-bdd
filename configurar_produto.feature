# language: pt

@US-0001 @configurar_produto

Funcionalidade: Configurar produto
    Como cliente da EBAC-SHOP
    Quero configurar meu produto de acordo com meu tamanho e gosto
    E escolher a quantidade
    Para depois inserir no carrinho

    Contexto:
        Dado que estou na página de um produto da EBAC-SHOP

    @criterio-1
    Cenário: Configurar o produto com cor, tamanho e quantidade válidos
        Quando configuro o produto com a cor "Azul", o tamanho "M" e a quantidade "1"
        Então o produto deve ser inserido no carrinho com a cor "Azul", o tamanho "M" e a quantidade "1"

    @criterio-1
    Esquema do Cenário: Seleções de cor, tamanho e quantidade são obrigatórias
        Quando tento comprar o produto com a cor <cor>, o tamanho <tamanho> e a quantidade <quantidade>
        Então devo ser avisado de que o campo obrigatório <campo_faltante> não foi preenchido

        Exemplos:
            | cor  | tamanho | quantidade | campo_faltante |
            |      | M       | 1          | cor            |
            | Azul |         | 1          | tamanho        |
            | Azul | M       |            | quantidade     |
            |      |         |            | cor            |

    @criterio-2
    Esquema do Cenário: Permitir até 10 produtos por venda
        Quando configuro o produto com a cor "Azul", o tamanho "M" e a quantidade <quantidade>
        Então o produto deve ser inserido no carrinho

        Exemplos:
            | quantidade |
            | 1          |
            | 9          |
            | 10         |

    @criterio-2
    Esquema do Cenário: Não permitir mais de 10 produtos por venda
        Quando tento comprar o produto com a cor "Azul", o tamanho "M" e a quantidade <quantidade>
        Então devo ser avisado de que o limite é de 10 produtos por venda

        Exemplos:
            | quantidade |
            | 11         |
            | 15         |
            | 20         |

    @criterio-3
    Cenário: Limpar a configuração e voltar ao estado original
        Dado que configurei o produto com a cor "Azul", o tamanho "M" e a quantidade "3"
        Quando clico no botão "Limpar"
        Então a configuração do produto deve voltar ao estado original
