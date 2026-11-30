> **Pasta independente:** Projeto final — classificação e priorização de amostras de DNA, dentro do repositório da disciplina.

# Projeto final - Classificacao e priorizacao de amostras de DNA

## 1. Pergunta

**Como identificar quais amostras de DNA apresentam concentracao e pureza adequadas aos criterios de uma analise molecular e organiza-las em ordem de prioridade?**

## 2. Objetivo

Ler uma tabela de amostras, avaliar cada registro por meio de operadores relacionais e logicos, classificar as amostras e ordena-las sem usar funcoes prontas de ordenacao.

## 3. Dados e criterios

Entrada: um arquivo CSV com tres colunas:

- `id`: identificador da amostra;
- `concentracao`: quantidade de DNA em ng/uL;
- `pureza`: razao espectrofotometrica A260/A280.

No exemplo didatico, uma amostra e elegivel se, **simultaneamente**:

- `concentracao >= 20` (ng/uL);
- `pureza >= 1.7`;
- `pureza <= 1.9`.

O valor de referencia de A260/A280 para DNA fica proximo a 1,8. O intervalo 1,7-1,9 aparece em materiais tecnicos, mas pode variar de acordo com o metodo. O limite de 20 ng/uL e **uma escolha didatica**, nao um criterio universal. Nem a razao A260/A280 nem a concentracao isoladamente confirmam adequacao a uma aplicacao real. Confirmacao requer criterios especificos da tecnica e, quando aplicavel, testes complementares.

## 4. Logica do algoritmo

1. Ler o CSV e validar os dados.
2. Percorrer as amostras com um laco `for`.
3. Verificar os criterios simultaneamente utilizando `&&` e operadores relacionais.
4. Classificar a amostra como **elegivel** ou **para reavaliacao** (com motivo).
5. Ordenar manualmente os registros: primeiro os elegiveis e, dentro de cada grupo, a maior concentracao primeiro.
6. Imprimir a tabela e exportar os resultados em outro CSV.

A ordenacao e feita comparando elementos e trocando linhas completas do conjunto de dados. **Nao sao usadas `sort()`, `order()`, `rank()` ou funcoes equivalentes.**

## 5. Fluxograma

[Visualizar o fluxograma no GitHub](fluxogramas/fluxograma_principal.md)

O arquivo `fluxogramas/fluxograma_principal.mmd` tambem pode ser aberto no Mermaid Live Editor. Para editar com formas graficas, abra `fluxogramas/fluxograma_principal.drawio` no draw.io.

## 6. Estrutura do projeto

```text
projeto_final_classificacao_DNA/
├── README.md
├── funcoes.R
├── projeto_final.R
├── testes.R
├── dados/
│   └── amostras_exemplo.csv
└── fluxogramas/
    ├── fluxograma_principal.md
    └── fluxograma_principal.mmd
```

## 7. Execucao

No terminal, dentro da pasta principal, com R instalado:

```bash
Rscript projeto_final.R
```

Para usar dados proprios:

```bash
Rscript projeto_final.R dados/meus_dados.csv
```

O programa imprime uma tabela e gera `resultado_classificacao.csv`.

Para verificar cenarios de teste:

```bash
Rscript testes.R
```

Se usar RStudio, abra a pasta do projeto como diretorio de trabalho e execute o script `projeto_final.R`.

## 8. Resultado esperado para os dados de exemplo

**6 de 10** amostras atendem aos limites didaticos. As elegiveis, em ordem de concentracao decrescente, sao:

`A05 (82)`, `A01 (67)`, `A07 (49)`, `A09 (42)`, `A04 (26)` e `A10 (21)`.

As amostras `A03`, `A06`, `A02` e `A08` ficam para reavaliacao.

Esse resultado e deduzido dos dados de exemplo; a execucao de R deve ser feita e conferida no computador ou Codespace antes da entrega.

## 9. Limitacoes

- Os dados fornecidos sao ficticios.
- Os criterios sao simplificacoes para pratica de programacao, nao um protocolo laboratorial validado.
- A utilizacao de DNA em PCR, sequenciamento ou outros ensaios depende de requisitos especificos.
- A ordenacao por concentracao e uma **priorizacao operacional**, nao uma pontuacao universal de qualidade.

## 10. Referencias tecnicas

- Thermo Fisher Scientific, NanoDrop: https://www.thermofisher.com/us/en/home/industrial/spectroscopy-elemental-isotope-analysis/molecular-spectroscopy/uv-vis-spectrophotometry/instruments/nanodrop/resources.html
- Sigma-Aldrich, Nucleic Acid Sample Preparation Methodology: https://www.sigmaaldrich.com/BR/en/technical-documents/protocol/genomics/dna-and-rna-purification/nucleic-acid-sample-preparation-methodology

**Nota:** consulte as regras de autoria do projeto final antes de submeter qualquer material produzido com assistencia de IA.
