# PARTE I - SEQUENCIAL - EXERCICIO 3
# Adaptacao do exercicio 12: calcular somente UM termo da serie de Leibniz.
# O indice k e inteiro e comeca em zero.

k <- 2
numerador <- 4 * (-1)^k
denominador <- 2 * k + 1
termo <- numerador / denominador

cat('Indice k:', k, '| Termo:', termo, '\n')
stopifnot(abs(termo - 0.8) < 1e-12)
