# 🧭 Sessão de Teste Exploratório (SBTM) — TechShop v1.0

## 1. Charter (*Test Charter*)
> **Explorar** os fluxos de autenticação, carrinho, cupons, frete e checkout da **TechShop v1.0**
> **com** dados vazios, valores-limite (BVA), cupons expirados, inspeção do console/logs e heurísticas de erro
> **para descobrir** falhas de segurança, inconsistências financeiras e bloqueadores de release.

## 2. Metadados da Sessão (*Session Sheet*)
- **Duração (*Time-box*):** 45 minutos
- **Ambiente:** Homologação · Web · Build `TechShop v1.0`
- **Técnicas & Heurísticas:** campos em branco, valores `0` e negativos, fronteiras numéricas (`199,99` × `200,00`), inspeção de logs do console e fluxos sem pré-condição.

## 3. Resumo das Descobertas
1. **BUG-01 (Segurança — Crítico / P0):** Login permite acesso apenas com usuário, ignorando campo de senha vazio.
2. **BUG-02 (Financeiro — Crítico / P0):** Carrinho permite reduzir quantidade para `0` e valores negativos, gerando subtotal negativo.
3. **BUG-03 (Regra de Negócio — Alta / Alta):** Cupom expirado é aceito e aplica desconto indevidamente.
4. **BUG-04 (Regra de Negócio — Média / Alta):** Limite de frete grátis diverge da regra especificada na fronteira de valor.
5. **BUG-05 (Checkout — Alta / Alta):** Botão de finalizar pedido confirma compra mesmo com carrinho vazio/quantidade inválida.
6. **BUG-06 (Imagem/UX — Baixa / Alta):** Erro visual/grafia de marca na interface principal (impacto de imagem na estreia).

## 4. Parecer da Sessão
**Release NO-GO.** A falha de autenticação sem senha (BUG-01) somada às inconsistências de cálculo financeiro e checkout inviabilizam a publicação em produção antes de correção e reteste completo.
