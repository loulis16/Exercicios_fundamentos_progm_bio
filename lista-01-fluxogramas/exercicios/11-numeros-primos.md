# Exercício 11 — Números primos

Verifique se o inteiro n é primo testando divisores de 2 até a raiz quadrada de n.

```mermaid
flowchart TD
    A([Início]) --> B[/Ler n inteiro/]
    B --> C{"n <= 1?"}
    C -->|Sim| N[/Exibir: Não é primo/]
    C -->|Não| D["divisor ← 2"]
    D --> E{"divisor * divisor <= n?"}
    E -->|Não| P[/Exibir: É primo/]
    E -->|Sim| G{"n % divisor == 0?"}
    G -->|Sim| N
    G -->|Não| H["divisor ← divisor + 1"]
    H --> E
    P --> Z([Fim])
    N --> Z
```

[Voltar ao índice](../README.md)
