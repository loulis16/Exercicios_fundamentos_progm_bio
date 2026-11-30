# PARTE II - REPETICAO - EXERCICIO 5
# Exercício 11: verifica divisores sem funcao pronta de primalidade.
# Controle: divisor; termina quando divisor^2 > n ou existe divisor exato.

eh_primo <- function(n) {
  if (n < 2) return(FALSE)
  divisor <- 2
  while (divisor * divisor <= n) {
    if (n %% divisor == 0) return(FALSE)
    divisor <- divisor + 1
  }
  return(TRUE)
}

n <- 29
cat('O numero', n, if (eh_primo(n)) 'e primo\n' else 'nao e primo\n')

stopifnot(eh_primo(2), eh_primo(29), eh_primo(97))
stopifnot(!eh_primo(1), !eh_primo(21), !eh_primo(100))
