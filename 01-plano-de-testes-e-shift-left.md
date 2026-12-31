# 📋 Plano de Testes & Revisão Shift-Left — TechShop v1.0

## 1. Atuação *Shift-Left* (Refinamento de Requisitos)
Antes do desenvolvimento e da execução de testes, a revisão da História de Usuário identificou lacunas críticas nos critérios de aceite:
- **Limites exatos de frete:** especificar se a isenção de frete grátis aplica-se em valores `>= R$ 200,00` ou apenas `> R$ 200,00`, além do valor fixo abaixo do limite (BVA).
- **Regras de cupom:** definir validade, comportamento com cupom expirado/inexistente e se o desconto acumula ou incide antes/depois do frete.
- **Regras de autenticação:** obrigatoriedade explícita de senha válida (proibir autenticação somente com e-mail/usuário).
- **Limites de carrinho:** proibir quantidade `<= 0` e bloquear finalização de pedido sem itens válidos.

---

## 2. Escopo e Riscos
- **Em escopo:** Login, Carrinho (adição/remoção/limites), Cupom de desconto, Cálculo de frete e Finalização de pedido.
- **Fora de escopo (v1.0):** Gateway bancário real, carga massiva e apps móveis nativos.
- **Principais riscos de negócio:**
  1. Acesso indevido a contas por falha de autenticação (Segurança / Crítico).
  2. Perda financeira por valores negativos ou cupons expirados aceitos (Financeiro / Alto).
  3. Frustração e perda de credibilidade por erro de marca/UX em página principal (Imagem / Prioridade Alta).

---

## 3. Estratégia — Pirâmide de Testes
| Camada | Foco na TechShop | Proporção esperada |
|---|---|---|
| **Base — Unitários** | Cálculo de desconto, regra de frete grátis (limites), validação de campos | Maior volume · feedback em segundos |
| **Meio — Integração / API** | Endpoints de login/auth, validação de cupom no backend, criação de pedido | Volume intermediário · contratos e regras |
| **Topo — E2E / UI + Exploratório** | Jornada crítica (login → carrinho → cupom → checkout) e exploração guiada por Charter | Menor volume automatizado · foco em fluxos críticos |

---

## 4. Critérios de Entrada e Saída (Go / No-Go)
- **Entrada:** ambiente de homologação disponível, build versionada (`v1.0`), massa de teste preparada e critérios de aceite refinados.
- **Saída (Release Go):** 100% dos cenários críticos executados, **zero bugs Blocker/Críticos abertos** (especialmente segurança e cálculo financeiro) e evidências anexadas no TMS/Jira.
