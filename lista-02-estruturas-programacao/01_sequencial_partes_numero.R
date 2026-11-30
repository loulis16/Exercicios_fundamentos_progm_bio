# PARTE I - SEQUENCIAL - EXERCICIO 1
# Tema adaptado do exercicio 14: decompor um numero de 4 algarismos.
# Operacoes em sequencia, sem condicional e sem repeticao.

numero <- 3025
parte_esquerda <- numero %/% 100  # divisao inteira
parte_direita <- numero %% 100    # resto da divisao
soma_partes <- parte_esquerda + parte_direita
quadrado_soma <- soma_partes * soma_partes

cat('Numero:', numero, '\n')
cat('Partes:', parte_esquerda, 'e', parte_direita, '\n')
cat('Soma:', soma_partes, '| Quadrado:', quadrado_soma, '\n')

# Teste com os dados escolhidos
stopifnot(parte_esquerda == 30, parte_direita == 25)
stopifnot(soma_partes == 55, quadrado_soma == 3025)
