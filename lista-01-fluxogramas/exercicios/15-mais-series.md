# Exercício 15 — Mais séries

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

[Voltar ao índice](../README.md)
