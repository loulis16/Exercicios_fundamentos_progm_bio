# Exercício 12 — O tal do π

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

[Voltar ao índice](../README.md)
