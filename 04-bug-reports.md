# 🐞 Bug Reports & Triagem (Matriz Severidade × Prioridade) — TechShop v1.0

> Padrão adotado: **1 bug = 1 ticket**, título no formato `[Onde/Módulo] O quê + Quando`, passos reproduzíveis, Resultado Atual × Esperado e classificação independente de Severidade (QA) e Prioridade (Negócio/PM).

---

## BUG-01 — [Login] Permite autenticação com campo senha vazio ao informar apenas o usuário
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Crítica (Blocker) · **Prioridade:** Urgente (P0)
- **Passos para Reproduzir:**
  1. Acessar a tela de Login da TechShop v1.0.
  2. Preencher apenas o campo de usuário/e-mail com uma conta válida.
  3. Deixar o campo **Senha** em branco e clicar em **Entrar**.
- **Resultado Atual:** O sistema autentica o usuário e libera acesso à área logada mesmo sem senha.
- **Resultado Esperado:** O acesso deve ser negado e exibida mensagem solicitando senha obrigatória.
- **Impacto:** Vulnerabilidade grave de autenticação — qualquer pessoa que conheça um e-mail/usuário acessa a conta.

---

## BUG-02 — [Carrinho] Permite quantidade zero e negativa ao clicar repetidamente no botão "-"
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Crítica · **Prioridade:** Urgente (P0)
- **Passos para Reproduzir:**
  1. Adicionar 1 item ao carrinho.
  2. Clicar no botão `-` duas ou mais vezes.
- **Resultado Atual:** A quantidade passa para `0` e depois `-1`, deixando o total do pedido negativo.
- **Resultado Esperado:** Impedir quantidade negativa (bloquear em `1` ou remover o item do carrinho ao chegar em `0`).

---

## BUG-03 — [Cupom] Aplica desconto indevidamente ao inserir cupom expirado
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Alta · **Prioridade:** Alta (P1)
- **Passos para Reproduzir:**
  1. Com 1 item no carrinho, digitar o cupom expirado no campo promocional.
  2. Clicar em **Aplicar**.
- **Resultado Atual:** O sistema aceita o cupom expirado e reduz o total da compra.
- **Resultado Esperado:** Recusar o cupom, manter o total original e exibir alerta de cupom expirado.

---

## BUG-04 — [Frete] Cálculo de frete grátis diverge na fronteira do valor mínimo
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Média · **Prioridade:** Alta (P1)
- **Passos para Reproduzir:**
  1. Montar carrinho exatamente no valor-limite da regra de frete grátis.
  2. Conferir o valor de frete calculado no resumo do pedido.
- **Resultado Atual:** O frete não respeita a regra de fronteira (`>=` vs `>`) combinada no refinamento.
- **Resultado Esperado:** Aplicar isenção exatamente a partir do limite especificado nos critérios de aceite.

---

## BUG-05 — [Checkout] Confirma pedido com carrinho vazio ou quantidade inválida ao clicar em Finalizar
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Alta · **Prioridade:** Alta (P1)
- **Passos para Reproduzir:**
  1. Deixar o carrinho sem itens válidos (quantidade `<= 0`).
  2. Clicar em **Finalizar Pedido**.
- **Resultado Atual:** Exibe confirmação de pedido concluído mesmo sem itens válidos.
- **Resultado Esperado:** Bloquear a finalização e alertar que o carrinho precisa conter ao menos 1 item válido.

---

## BUG-06 — [Header/Home] Erro de grafia/identidade visual da marca na página principal
- **Ambiente:** Homologação · TechShop v1.0 · Web
- **Severidade:** Baixa (Cosmético) · **Prioridade:** Alta (Imagem/Lançamento)
- **Passos para Reproduzir:**
  1. Abrir a tela inicial da TechShop v1.0.
  2. Observar o título/logotipo exibido no cabeçalho principal.
- **Resultado Atual:** Nome da marca/título aparece com grafia incorreta na home.
- **Resultado Esperado:** Exibir a grafia oficial da marca ("TechShop") sem erros ortográficos.
