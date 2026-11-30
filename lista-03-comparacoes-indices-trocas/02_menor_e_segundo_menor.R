# LISTA 1 - EXERCICIO 2: Menor e segundo menor valor
# Percorre o vetor e guarda indices. Nao utiliza min() ou which.min().
# Neste algoritmo, o segundo menor e o segundo menor valor DISTINTO.

temperatura <- c(28.3, 24.1, 31.7, 22.8, 26.5, 29.2)

indice_menor <- 1
if (length(temperatura) > 1) {
  for (i in 2:length(temperatura)) {
    if (temperatura[i] < temperatura[indice_menor]) {
      indice_menor <- i
    }
  }
}

indice_segundo <- NA_integer_
for (i in seq_along(temperatura)) {
  # Descarta o menor valor e eventuais empates com ele.
  if (temperatura[i] > temperatura[indice_menor]) {
    if (is.na(indice_segundo)) {
      indice_segundo <- i
    } else if (temperatura[i] < temperatura[indice_segundo]) {
      indice_segundo <- i
    }
  }
}

cat("Menor valor:", temperatura[indice_menor],
    "| Posicao:", indice_menor, "\n")
if (is.na(indice_segundo)) {
  cat("Nao existe segundo menor valor distinto.\n")
} else {
  cat("Segundo menor valor distinto:", temperatura[indice_segundo],
      "| Posicao:", indice_segundo, "\n")
}

stopifnot(indice_menor == 4, temperatura[indice_menor] == 22.8)
stopifnot(indice_segundo == 2, temperatura[indice_segundo] == 24.1)
