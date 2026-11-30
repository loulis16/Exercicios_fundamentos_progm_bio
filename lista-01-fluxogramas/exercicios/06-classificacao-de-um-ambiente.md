# Exercício 6 — Classificação de um ambiente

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

[Voltar ao índice](../README.md)
