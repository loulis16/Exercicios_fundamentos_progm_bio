# Exercício 5 — Alerta ambiental

Emita alerta quando temperatura da água for superior a 30 °C ou oxigênio dissolvido inferior a 3 mg/L.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler temperatura e oxigenio/]
    B --> C{"temperatura > 30 OU oxigenio < 3?"}
    C -->|Sim| D[/Exibir: Alerta ambiental/]
    C -->|Não| E[/Exibir: Condições sem alerta/]
    D --> F([Fim])
    E --> F
```

[Voltar ao índice](../README.md)
