# Exercício 1 — Temperatura da água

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

[Voltar ao índice](../README.md)
