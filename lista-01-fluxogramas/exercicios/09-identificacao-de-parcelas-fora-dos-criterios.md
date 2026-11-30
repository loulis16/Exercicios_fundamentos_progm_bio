# Exercício 9 — Identificação de parcelas fora dos critérios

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

[Voltar ao índice](../README.md)
