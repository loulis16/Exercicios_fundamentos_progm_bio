# Exercício 4 — Identificação de uma espécie por características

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

[Voltar ao índice](../README.md)
