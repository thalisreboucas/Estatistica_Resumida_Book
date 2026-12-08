# Estatística Resumida · 2ª edição

Livro aberto de estatística aplicada, da média ao modelo, com teoria, fórmula e código em R.
Publicado em Quarto, na identidade visual **thr** (Thalis Rebouças).

## Estrutura

| Parte | Capítulos |
|---|---|
| I · Fundamentos | Dados e variáveis · Probabilidade · Descritiva · Visualização |
| II · Inferência | Amostragem e estimação · Testes de hipóteses · Paramétricos · Categóricos · Não paramétricos · Correlação · ANOVA · Poder |
| III · Modelagem | Regressão linear · MLG · Multivariada · Séries temporais · Sobrevivência |
| IV · Inferência avançada | Bayes e MCMC · Inferência causal · Modelos mistos e GAM · Alta dimensão |
| V · Aprendizado de máquina e IA | Fundamentos de ML · Árvores e ensembles · Deep learning · Tokens, n-gramas e embeddings · Transformers e LLMs |
| Apêndices | Formulário · Qual teste usar · Respostas |

## Como gerar

Requer [Quarto](https://quarto.org) ≥ 1.4 e R ≥ 4.1.

```r
install.packages(c("ggplot2", "dplyr", "tidyr", "MASS", "cluster", "survival",
                   "boot", "patchwork", "ragg", "scales", "knitr", "rmarkdown",
                   "lme4", "mgcv", "glmnet", "rpart", "randomForest", "e1071"))
```

```bash
quarto render          # gera o site em docs/
quarto preview         # pré-visualização com recarga automática
```

A pasta `docs/` é publicada pelo GitHub Pages. Para os gráficos usarem Montserrat, instale a fonte no sistema.

## Identidade

- Tema: `assets/thr.scss` (preto, padrão) e `assets/thr-papel.scss` (claro), com regras comuns em `assets/_thr-regras.scss`.
- Gráficos: `theme_thr()` e paleta em `R/_common.R`. Séries em cinza, no máximo um acento brasa (`#D2652F`) por gráfico.
- Capa: `assets/cover.png`, gerada por script a partir do manual de identidade.
