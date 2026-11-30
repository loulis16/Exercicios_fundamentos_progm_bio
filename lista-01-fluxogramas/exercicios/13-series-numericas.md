# Exercício 13 — Séries numéricas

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

[Voltar ao índice](../README.md)
