# Exercício 7 — Triagem de amostras biológicas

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

[Voltar ao índice](../README.md)
