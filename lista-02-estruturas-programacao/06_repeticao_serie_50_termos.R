# PARTE II - REPETICAO - EXERCICIO 6
# Exercicio 15: soma dos 50 primeiros termos (2*3)/(X+3) + ...
# Controle: k; termino: k chega a 50 (for).
# Os termos usam numeros impares: 3,5,7,...,101.

soma_serie <- function(x) {
  total <- 0
  for (k in 1:50) {
    impar <- 2 * k + 1
    denominador <- x + impar
    if (denominador == 0) stop('Divisao por zero no termo ', k)
    termo <- (2 * impar) / denominador
    total <- total + termo
  }
  return(total)
}

x <- 1
resultado <- soma_serie(x)
cat('Soma dos primeiros 50 termos para X =', x, ':',
    format(resultado, digits = 12), '\n')

# Valor de referencia calculado independentemente para X=1.
stopifnot(abs(soma_serie(1) - 96.481186818533) < 1e-7)
# No caso X=0, cada termo e exatamente 2.
stopifnot(abs(soma_serie(0) - 100) < 1e-12)
