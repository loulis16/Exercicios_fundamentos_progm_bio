# Exercício 2 — Contagem de indivíduos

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

[Voltar ao índice](../README.md)
