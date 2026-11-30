> **Pasta independente:** Lista 1 — 15 fluxogramas, dentro do repositório da disciplina.

# Lista de exercícios — operadores relacionais e lógicos em fluxogramas

**15 resoluções em Mermaid, prontas para visualizar no GitHub.**

O enunciado pede fluxogramas usando os símbolos convencionais. Os diagramas abaixo seguem essas regras: **elipse** (`([ ])`) para início/fim, **paralelogramo** (`[/ /]`) para leitura/exibição, **retângulo** (`[ ]`) para processamento, **losango** (`{ }`) para decisão e **setas** para o fluxo. As setas dos losangos possuem rótulos **Sim/Não**.

## Como usar

1. Crie um repositório no GitHub e envie este `README.md`. O GitHub mostra os fluxogramas automaticamente.
2. Para editar um exercício, abra seu arquivo individual em `exercicios/` e altere o trecho entre ` ```mermaid ` e ` ``` `.
3. Você também pode copiar o bloco Mermaid para o [Mermaid Live Editor](https://mermaid.live/) para visualizar, editar ou exportar como imagem.
4. Nesta lista, o professor solicita fluxogramas — os arquivos principais são `.drawio`, acompanhados das versões `.md` e `.mmd`.

> **Observações sobre a lista:** nos exercícios 12 e 13, o critério da diferença é `0.000000000005` (5 × 10⁻¹²). A série de Leibniz é extremamente lenta: seriam cerca de **400 bilhões de parcelas** para alcançar esse critério por diferenças sucessivas, portanto o fluxograma está matematicamente correto, mas a execução literal é impraticável. No exercício 13 o enunciado chama o resultado de `n`, embora use a mesma série para π. No exercício 15, a divisão não existe se `X` for -3, -5, …, -101; o fluxograma protege esse caso.

## Fluxogramas
### 1. Temperatura da água

Leia a temperatura e indique se é superior a 25 °C.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura/]
    B --> C{"temperatura > 25?"}
    C -->|Sim| D[/Exibir: Temperatura elevada/]
    C -->|Não| E[/Exibir: Temperatura dentro do limite/]
    D --> F([Fim])
    E --> F
```

### 2. Contagem de indivíduos

Verifique se foram capturados pelo menos 20 peixes.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler numero_peixes/]
    B --> C{"numero_peixes >= 20?"}
    C -->|Sim| D[/Exibir: Meta atingida/]
    C -->|Não| E[/Exibir: Meta não atingida/]
    D --> F([Fim])
    E --> F
```

### 3. Verificação de uma faixa de valores

Verifique se a temperatura está no intervalo fechado de 18 °C a 30 °C.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura/]
    B --> C{"temperatura >= 18 E temperatura <= 30?"}
    C -->|Sim| D[/Exibir: Dentro da faixa de interesse/]
    C -->|Não| E[/Exibir: Fora da faixa de interesse/]
    D --> F([Fim])
    E --> F
```

### 4. Identificação de uma espécie por características

Considere simultaneamente comprimento corporal maior que 10 cm e massa inferior a 50 g.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler comprimento e massa/]
    B --> C{"comprimento > 10 E massa < 50?"}
    C -->|Sim| D[/Exibir: Atende aos dois critérios/]
    C -->|Não| E[/Exibir: Não atende aos dois critérios/]
    D --> F([Fim])
    E --> F
```

### 5. Alerta ambiental

Emita alerta quando temperatura da água for superior a 30 °C ou oxigênio dissolvido inferior a 3 mg/L.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura e oxigenio/]
    B --> C{"temperatura > 30 OU oxigenio < 3?"}
    C -->|Sim| D[/Exibir: Alerta ambiental/]
    C -->|Não| E[/Exibir: Condições sem alerta/]
    D --> F([Fim])
    E --> F
```

### 6. Classificação de um ambiente

Uma lagoa é prioritária quando temperatura > 28 °C e (oxigênio < 4 mg/L ou pH < 5,5).

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura, oxigenio e pH/]
    B --> C{"(temperatura > 28) E ((oxigenio < 4) OU (pH < 5.5))?"}
    C -->|Sim| D[/Exibir: Lagoa prioritária/]
    C -->|Não| E[/Exibir: Lagoa não prioritária/]
    D --> F([Fim])
    E --> F
```

### 7. Triagem de amostras biológicas

Encaminhe amostras se DNA > 50 ou se DNA > 30 e pureza >= 1,8.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler concentracao e pureza/]
    B --> C{"(concentracao > 50) OU ((concentracao > 30) E (pureza >= 1.8))?"}
    C -->|Sim| D[/Exibir: Encaminhar para análise adicional/]
    C -->|Não| E[/Exibir: Não encaminhar/]
    D --> F([Fim])
    E --> F
```

### 8. Verificação de ausência de dados

Considere registro incompleto quando a variável booleana temperatura_registrada for falsa.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura_registrada/]
    B --> C{"NÃO temperatura_registrada?"}
    C -->|Sim| D[/Exibir: Registro incompleto/]
    C -->|Não| E[/Exibir: Registro completo/]
    D --> F([Fim])
    E --> F
```

### 9. Identificação de parcelas fora dos critérios

Uma parcela é inadequada se NÃO cumprir simultaneamente área >= 100 m² e espécies >= 10.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler area e especies/]
    B --> C{"NÃO ((area >= 100) E (especies >= 10))?"}
    C -->|Sim| D[/Exibir: Parcela inadequada/]
    C -->|Não| E[/Exibir: Parcela adequada/]
    D --> F([Fim])
    E --> F
```

### 10. Classificação de registros

Registro válido: abundância > 0, coordenadas disponíveis e identificação NÃO duvidosa.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler abundancia, coordenadas_disponiveis e identificacao_duvidosa/]
    B --> C{"(abundancia > 0) E coordenadas_disponiveis E (NÃO identificacao_duvidosa)?"}
    C -->|Sim| D[/Exibir: Válido/]
    C -->|Não| E[/Exibir: Inválido/]
    D --> F([Fim])
    E --> F
```

### 11. Números primos

Verifique se o inteiro n é primo testando divisores de 2 até a raiz quadrada de n.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler n inteiro/]
    B --> C{"n <= 1?"}
    C -->|Sim| N[/Exibir: Não é primo/]
    C -->|Não| D["divisor ← 2"]
    D --> E{"divisor * divisor <= n?"}
    E -->|Não| P[/Exibir: É primo/]
    E -->|Sim| G{"n % divisor == 0?"}
    G -->|Sim| N
    G -->|Não| H["divisor ← divisor + 1"]
    H --> E
    P --> Z([Fim])
    N --> Z
```

### 12. O tal do π

Use a série de Leibniz e pare quando a diferença absoluta entre somas consecutivas for <= 0,000000000005.

```mermaid
flowchart TD
    A([Início]) --> B["k ← 0; pi ← 0; diferenca ← 1"]
    B --> C{"diferenca <= 0.000000000005?"}
    C -->|Sim| I[/Exibir pi/]
    C -->|Não| D["pi_anterior ← pi"]
    D --> E["termo ← 4 * (-1)^k / (2*k + 1)"]
    E --> F["pi ← pi + termo"]
    F --> G["diferenca ← abs(pi - pi_anterior)"]
    G --> H["k ← k + 1"]
    H --> C
    I --> J([Fim])
```

### 13. Séries numéricas

A lista repete a série anterior, mas chama o resultado de n. Calcule a soma n com a mesma regra de parada.

```mermaid
flowchart TD
    A([Início]) --> B["k ← 0; n ← 0; diferenca ← 1"]
    B --> C{"diferenca <= 0.000000000005?"}
    C -->|Sim| I[/Exibir n/]
    C -->|Não| D["n_anterior ← n"]
    D --> E["parcela ← 4 * (-1)^k / (2*k + 1)"]
    E --> F["n ← n + parcela"]
    F --> G["diferenca ← abs(n - n_anterior)"]
    G --> H["k ← k + 1"]
    H --> C
    I --> J([Fim])
```

### 14. 3025

Verifique se um inteiro com quatro algarismos é igual ao quadrado da soma de seus dois blocos de dois dígitos.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler numero inteiro de 4 algarismos/]
    B --> C["primeiros ← numero // 100"]
    C --> D["ultimos ← numero % 100"]
    D --> E{"(primeiros + ultimos)^2 == numero?"}
    E -->|Sim| F[/Exibir: Possui a propriedade/]
    E -->|Não| G[/Exibir: Não possui a propriedade/]
    F --> H([Fim])
    G --> H
```

### 15. Mais séries

Calcule e exiba os primeiros 50 termos da série de parcelas 2m/(X+m), com m ímpar de 3 a 101; exiba a soma.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler X/]
    B --> C["soma ← 0; i ← 1"]
    C --> D{"i <= 50?"}
    D -->|Não| J[/Exibir soma total/]
    D -->|Sim| E["m ← 2*i + 1"]
    E --> F{"X + m == 0?"}
    F -->|Sim| K[/Exibir: Série indefinida para este X/]
    F -->|Não| G["termo ← (2*m) / (X + m)"]
    G --> H[/Exibir termo/]
    H --> I["soma ← soma + termo; i ← i + 1"]
    I --> D
    J --> L([Fim])
    K --> L
```
