# LISTA 1 - EXERCICIO 3: Organizar um vetor do menor para o maior
# Algoritmo: selection sort, procurando o menor elemento dos restantes.

comprimento <- c(12.4, 8.7, 15.2, 6.3, 10.1, 9.5)
n <- length(comprimento)

if (n > 1) {
  for (i in seq_len(n - 1)) {
    indice_menor <- i
    for (j in seq.int(i + 1, n)) {
      if (comprimento[j] < comprimento[indice_menor]) {
        indice_menor <- j
      }
    }

    temporario <- comprimento[i]
    comprimento[i] <- comprimento[indice_menor]
    comprimento[indice_menor] <- temporario
  }
}

cat("Comprimentos ordenados:\n")
print(comprimento)
stopifnot(identical(comprimento, c(6.3, 8.7, 9.5, 10.1, 12.4, 15.2)))
