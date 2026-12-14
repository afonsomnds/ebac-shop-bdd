# Language: pt

@US-0001 @configurar_produto

Funcionalidade: Configurar produto
    Como cliente da EBAC-SHOP
    Quero configurar meu produto de acordo com meu tamanho e gosto
    E escolher a quantidade
    Para depois inserir no carrinho

    Contexto:
        Dado que estou na página de um produto da EBAC-SHOP

    Cenário: Configurar o produto com cor, tamanho e quantidade válidos
        Quando seleciono a cor "Azul"
        E seleciono o tamanho "M"
        E informo a quantidade "1"
        E clico no botão "Comprar"
        Então o produto deve ser inserido no carrinho
        E o carrinho deve exibir o produto na cor "Azul", tamanho "M" e quantidade "1"

    @criterio-1
    Esquema do Cenário: Seleções de cor, tamanho e quantidade são obrigatórias
        Quando seleciono a cor "<cor>"
        E seleciono o tamanho "<tamanho>"
        E informo a quantidade "<quantidade>"
        E clico no botão "Comprar"
        Então o produto não deve ser inserido no carrinho
        E devo ser avisado de que o campo obrigatório "<campo_faltante>" não foi preenchido

        Exemplos:
            | cor  | tamanho | quantidade | campo_faltante |
            |      | M       | 1          | cor            |
            | Azul |         | 1          | tamanho        |
            | Azul | M       |            | quantidade     |
            |      |         |            | cor            |

    @criterio-2
    Esquema do Cenário: Permitir apenas até 10 produtos por venda
        Quando seleciono a cor "Azul"
        E seleciono o tamanho "M"
        E informo a quantidade "<quantidade>"
        E clico no botão "Comprar"
        Então o produto deve ser inserido no carrinho

        Exemplos:
            | quantidade |
            | 1          |
            | 9          |
            | 10         |

    Esquema do Cenário: Não permitir mais de 10 produtos por venda
        Quando seleciono a cor "Azul"
        E seleciono o tamanho "M"
        E informo a quantidade "<quantidade>"
        E clico no botão "Comprar"
        Então o produto não deve ser inserido no carrinho
        E devo ser avisado de que o limite é de 10 produtos por venda

        Exemplos:
            | quantidade |
            | 11         |
            | 15         |
            | 20         |

    @criterio-3
    Cenário: Limpar a configuração e voltar ao estado inicial
        Quando seleciono a cor "Azul"
        E seleciono o tamanho "M"
        E informo a quantidade "1"
        E clico no botão "Limpar"
        Então a cor não deve estar selecionada
        E o tamanho não deve estar selecionado
        E a quantidade deve ser resetada para "1"