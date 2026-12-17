# Modelos Lineares Generalizados

Laboratórios e relatórios da disciplina *Modelos de Regressão e Modelos Lineares Generalizados*
(pós-graduação, UFRJ, 2026.2), feitos em R e Quarto. A maior parte dos laboratórios foi feita em grupo;
os autores de cada um estão no próprio relatório.

> **Trabalho final:** modelo de xG (gols esperados) bayesiano com dados abertos da StatsBomb, em
> [jovicma/xG-Bayesiano](https://github.com/jovicma/xG-Bayesiano).

## Conteúdo

| Arquivo(s) | Tema |
|---|---|
| `mlg.R` | Regressão como projeção: matriz de delineamento, matriz chapéu e resíduos num exemplo de 3 pontos |
| `relatorio_lab_mlg.qmd` / `.html` | **Transferência transgeracional de renda** (Partes A a D): regressão linear normal, colinearidade (`homem` + `mulher` = 1), seleção de covariáveis e diagnóstico, sobre um banco simulado gerado por outro grupo da turma |
| `relatorio_zylox.qmd` / `.html` | **Missão Zylox**: consultoria de regressão linear com interação massa × espécie, termo quadrático, testes de termos adicionais e diagnóstico de resíduos |
| `atividade_laboratorio_mlg_aula08.qmd` / `.pdf` / `.html` | Respostas de contagem e positivas: modelo Normal × Poisson com ligação log, suporte da resposta e intervalos para a média (itens A a E) |
| `laboratorio_resposta_binomial_agrupada.pdf` | Resposta binomial agrupada: regressão logística e comparação das ligações logito, probito e complemento log-log |
| `relatorio_diagnostico_mlg_corrigido.qmd` / `.pdf` | Sobredispersão e diagnóstico: Poisson com exposição, resíduos de Pearson e deviance, quase-Poisson, binomial negativa, calibração de modelo logístico e especificação da média |

## Como reproduzir

Requisitos: R com `tidyverse`, `broom`, `emmeans`, `knitr`, `lmtest`, `patchwork` e `MASS`; Quarto para renderizar
(`quarto render <arquivo>.qmd`).

As bases de dados não estão no repositório: foram fornecidas pela disciplina (`item_*.csv`, `dados_diagnostico_*.csv`,
`dados_zylox_historico_atualizado.csv`) ou geradas por outro grupo da turma (`banco_transferencia_renda.csv`). Para
renderizar um relatório, coloque o arquivo correspondente nesta pasta: os `.qmd` leem os dados por caminho relativo. Os HTML e PDF já renderizados estão versionados.
