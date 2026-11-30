# Exercício 3 — Verificação de uma faixa de valores

Verifique se a temperatura está no intervalo fechado de 18 °C a 30 °C.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura/]
    B --> C{"temperatura >= 18 E temperatura <= 30?"}
    C -->|Sim| D[/Exibir: Dentro da faixa de interesse/]
    C -->|Não| E[/Exibir: Fora da faixa de interesse/]
    D --> F([Fim])
    E --> F
```

[Voltar ao índice](../README.md)
