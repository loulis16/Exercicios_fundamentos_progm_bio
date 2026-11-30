# Exercício 8 — Verificação de ausência de dados

Considere registro incompleto quando a variável booleana temperatura_registrada for falsa.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura_registrada/]
    B --> C{"NÃO temperatura_registrada?"}
    C -->|Sim| D[/Exibir: Registro incompleto/]
    C -->|Não| E[/Exibir: Registro completo/]
    D --> F([Fim])
    E --> F
```

[Voltar ao índice](../README.md)
