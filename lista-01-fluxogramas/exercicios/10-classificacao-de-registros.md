# Exercício 10 — Classificação de registros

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

[Voltar ao índice](../README.md)
