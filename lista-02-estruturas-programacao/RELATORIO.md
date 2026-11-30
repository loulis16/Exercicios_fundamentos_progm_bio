# Relatório — Lista 2: estruturas de programação

## Observação sobre o enunciado

O texto introdutório menciona **três** atividades sequenciais, **três** de repetição e **três** de decisão, mas o formulário de entrega mostra apenas **seis** espaços (três sequenciais e três de repetição). Para atender à exigência mais abrangente, este material inclui **nove exercícios**, com uma Parte III adicional para estruturas de decisão. Confirme o formato de entrega com o professor.

As atividades sequenciais 1–3 são adaptações dos temas da Lista 1, de acordo com a autorização expressa no enunciado.

Os resultados abaixo são **esperados** a partir da lógica e dos dados; os scripts devem ser executados em R para conferência.

## Parte I — Estruturas sequenciais

### 1. Decomposição de um número
**Nome do exercício:** Decomposição de um número
**Lógica utilizada:** Usa divisão inteira e resto para separar os pares de dígitos de 3025; calcula sua soma e o quadrado, sem laços.
**Teste:** 3025
**Resultado e interpretação:** 30 e 25; soma 55; quadrado 3025.
**Código em R:** [`01_sequencial_partes_numero.R`](01_sequencial_partes_numero.R)

### 2. Densidade de indivíduos
**Nome do exercício:** Densidade de indivíduos
**Lógica utilizada:** Divide a contagem de indivíduos pela área amostrada, supondo que a área seja positiva.
**Teste:** 32 indivíduos e área de 80 m²
**Resultado e interpretação:** 0,4 indivíduo/m².
**Código em R:** [`02_sequencial_densidade.R`](02_sequencial_densidade.R)

### 3. Termo da série de Leibniz
**Nome do exercício:** Termo da série de Leibniz
**Lógica utilizada:** Aplica diretamente a fórmula do termo para um único índice k, sem acumular parcelas.
**Teste:** k = 2
**Resultado e interpretação:** 0,8.
**Código em R:** [`03_sequencial_termo_leibniz.R`](03_sequencial_termo_leibniz.R)

## Parte II — Estruturas de repetição

### 4. Contagem de peixes
**Nome do exercício:** Contagem de peixes
**Lógica utilizada:** Percorre as capturas com `for`, acumula o total e verifica se ele chega a 20. Controle: índice `i`; término: final do vetor.
**Teste:** 5, 8, 4, 6
**Resultado e interpretação:** 23 peixes; meta atingida.
**Código em R:** [`04_repeticao_contagem_peixes.R`](04_repeticao_contagem_peixes.R)

### 5. Números primos
**Nome do exercício:** Números primos
**Lógica utilizada:** Tenta divisores com `while`, desde 2 até que o divisor² ultrapasse n. Controle: `divisor`; término: divisor encontrado ou limite alcançado.
**Teste:** n = 29; testes 2, 21, 97 e 100
**Resultado e interpretação:** 29 é primo; 2 e 97 também; 21 e 100 não são.
**Código em R:** [`05_repeticao_numeros_primos.R`](05_repeticao_numeros_primos.R)

### 6. Série com 50 termos
**Nome do exercício:** Série com 50 termos
**Lógica utilizada:** Para cada k de 1 a 50, calcula o ímpar 2k+1 e acumula 2(2k+1)/(X+2k+1). Controle: `k`; término: k=50.
**Teste:** X = 1
**Resultado e interpretação:** Soma aproximada = 96.481186819.
**Código em R:** [`06_repeticao_serie_50_termos.R`](06_repeticao_serie_50_termos.R)

## Parte III — Estruturas de decisão (adicional)

### 7. Temperatura da água
**Nome do exercício:** Temperatura da água
**Lógica utilizada:** Usa `if/else` para diferenciar temperaturas maiores que 25 °C dos demais valores.
**Teste:** 27 °C e 25 °C
**Resultado e interpretação:** Elevada; dentro do limite.
**Código em R:** [`07_decisao_temperatura.R`](07_decisao_temperatura.R)

### 8. Alerta ambiental
**Nome do exercício:** Alerta ambiental
**Lógica utilizada:** Aciona o alerta quando temperatura >30 °C ou oxigênio <3 mg/L, usando o operador lógico OU.
**Teste:** 29 °C e oxigênio 2,6 mg/L; 30 °C e oxigênio 3 mg/L
**Resultado e interpretação:** Alerta ambiental; condições sem alerta.
**Código em R:** [`08_decisao_alerta_ambiental.R`](08_decisao_alerta_ambiental.R)

### 9. Classificação de lagoa
**Nome do exercício:** Classificação de lagoa
**Lógica utilizada:** A temperatura deve ser >28 °C e simultaneamente ao menos uma entre oxigênio <4 mg/L e pH <5,5.
**Teste:** 29 °C, oxigênio 5 mg/L, pH 5,2
**Resultado e interpretação:** Lagoa prioritária.
**Código em R:** [`09_decisao_lagoa_prioritaria.R`](09_decisao_lagoa_prioritaria.R)
