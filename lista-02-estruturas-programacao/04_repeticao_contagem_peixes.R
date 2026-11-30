# PARTE II - REPETICAO - EXERCICIO 4
# Adaptacao da contagem de individuos: soma capturas em varios trechos.
# Controle: i; termino: ultimo indice do vetor capturas (for).

contar_peixes <- function(capturas) {
  total <- 0
  for (i in seq_along(capturas)) {
    total <- total + capturas[i]
  }
  return(total)
}

capturas <- c(5, 8, 4, 6)
total <- contar_peixes(capturas)
cat('Total de peixes:', total, '\n')
if (total >= 20) {
  cat('Meta atingida\n')
} else {
  cat('Meta nao atingida\n')
}

stopifnot(contar_peixes(c(5, 8, 4, 6)) == 23)
stopifnot(contar_peixes(c(1, 1, 1)) == 3)
stopifnot(contar_peixes(numeric(0)) == 0)
