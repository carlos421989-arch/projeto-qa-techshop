# 🛒 Projeto 1 — QA Manual & Estratégia de Testes (TechShop v1.0)

> Projeto prático de portfólio focado em **Qualidade de Software ponta a ponta**: refinamento *Shift-Left*, Plano de Testes, Pirâmide de Testes, especificações em **BDD/Gherkin**, **Teste Exploratório (SBTM com Charter)**, **Bug Reports profissionais** com evidências de console/logs e **triagem de Release (Go/No-Go)**.

---

## 🎯 Contexto da Aplicação
A **TechShop v1.0** é uma aplicação web de e-commerce composta por:
- Autenticação de clientes (login);
- Catálogo e carrinho de compras com controle de quantidade;
- Aplicação de cupons promocionais e cálculo de frete com regra de isenção por valor-limite;
- Fluxo de checkout e confirmação de pedido.

---

## 📂 Estrutura de Entregáveis
| Arquivo | Conteúdo |
|---|---|
| [`01-plano-de-testes-e-shift-left.md`](./01-plano-de-testes-e-shift-left.md) | Revisão de critérios de aceite (*Shift-Left*), escopo, riscos, critérios de entrada/saída e Pirâmide de Testes |
| [`02-cenarios-bdd.feature`](./02-cenarios-bdd.feature) | Especificação comportamental em Gherkin (`Funcionalidade`, `Contexto/Background`, `Cenário` e `Esquema do Cenário`) |
| [`03-sessao-exploratoria-charter.md`](./03-sessao-exploratoria-charter.md) | Charter no padrão Elisabeth Hendrickson + *Session Sheet* (SBTM) |
| [`04-bug-reports.md`](./04-bug-reports.md) | Relatórios detalhados dos 6 defeitos encontrados, classificados na Matriz Severidade × Prioridade |

---

## 📊 Resumo Executivo da Execução
- **Defeitos encontrados na sessão exploratória:** `6` (incluindo falha crítica de segurança no login sem senha)
- **Decisão recomendada de Release:** **NO-GO** até correção dos bloqueadores (autenticação sem senha, subtotal/quantidade negativa e aprovação de cupom expirado/checkout vazio)
- **Técnicas aplicadas:** *Shift-Left*, Partição de Equivalência, Análise de Valor-Limite (BVA), BDD/Gherkin, Teste Exploratório baseado em sessão (SBTM) e Matriz Severidade × Prioridade.

**Próximo passo:** automatizar estes testes.


**Por onde começar:** leia primeiro os bugs, no arquivo 04.
