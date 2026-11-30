# Fluxograma: classificacao e priorizacao de amostras de DNA

O diagrama representa a leitura dos dados, a verificacao de criterios e a ordenacao manual dos registros.

```mermaid
flowchart TD
    A([Inicio]) --> B[/Ler amostras: ID, concentracao e pureza/]
    B --> C[Definir limites e i = 1]
    C --> D{"i <= N?"}
    D -->|Sim| E{"concentracao >= 20 E pureza >= 1.7 E pureza <= 1.9?"}
    E -->|Sim| F[Marcar amostra como elegivel]
    E -->|Nao| G[Marcar amostra para reavaliacao]
    F --> H[i = i + 1]
    G --> H
    H --> D
    D -->|Nao| I[Iniciar ordenacao manual: i = 1]
    I --> J{"i < N?"}
    J -->|Sim| K[j = i + 1]
    K --> L{"j <= N?"}
    L -->|Sim| M{"Amostra j tem prioridade sobre i?"}
    M -->|Sim| O[Trocar as linhas i e j]
    M -->|Nao| P[j = j + 1]
    O --> P
    P --> L
    L -->|Nao| Q[i = i + 1]
    Q --> J
    J -->|Nao| R[/Exibir classificacao e salvar CSV/]
    R --> S([Fim])
```

**Observacao:** no codigo R, as amostras nao elegiveis recebem uma explicacao mais especifica (concentracao baixa, pureza fora da faixa ou ambos), mesmo que o fluxograma principal as agrupe como "para reavaliacao".
