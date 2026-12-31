# language: pt
Funcionalidade: Carrinho, Cupom e Checkout na TechShop
  Como um cliente autenticado na TechShop
  Quero gerenciar itens no carrinho, aplicar cupons válidos e finalizar meu pedido
  Para concluir a compra com o valor correto e segurança

  Contexto:
    Dado que o cliente está autenticado com credenciais válidas
    E possui 1 unidade do produto "Headset Gamer" no valor de R$ 200,00 no carrinho

  Cenário: Aplicar cupom promocional válido
    Quando aplica o cupom "TECH10"
    Então o sistema deve conceder 10% de desconto sobre o subtotal
    E o valor final exibido deve refletir o desconto aplicado

  Cenário: Recusar cupom expirado
    Quando aplica o cupom "EXPIRADO"
    Então o desconto não deve ser aplicado
    E deve exibir uma mensagem informando que o cupom está inválido ou expirado

  Esquema do Cenário: Validação do valor-limite para frete grátis
    Dado que o subtotal do carrinho é "<subtotal>"
    Quando o sistema calcula o valor do frete
    Então o frete exibido deve ser "<frete>"

    Exemplos:
      | subtotal  | frete    |
      | R$ 199,99 | R$ 20,00 |
      | R$ 200,00 | Grátis   |
      | R$ 200,01 | Grátis   |

  Cenário: Bloquear autenticação sem senha
    Dado que o cliente está na tela de login da TechShop
    Quando informa apenas o usuário e deixa o campo senha vazio
    E solicita entrar na conta
    Então o acesso deve ser bloqueado
    E o sistema deve exibir mensagem indicando que a senha é obrigatória
