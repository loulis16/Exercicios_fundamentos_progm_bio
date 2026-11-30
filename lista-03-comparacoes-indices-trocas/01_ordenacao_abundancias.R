# LISTA 1 - EXERCICIO 1: Ordenacao de abundancias
# Algoritmo: ordenacao por selecao (selection sort), sem sort() ou order().

especies <- c("E1", "E2", "E3", "E4", "E5")
abundancia <- c(23, 5, 17, 42, 11)

n <- length(abundancia)
if (n > 1) {
  for (i in seq_len(n - 1)) {
    indice_menor <- i
    for (j in seq.int(i + 1, n)) {
      if (abundancia[j] < abundancia[indice_menor]) {
        indice_menor <- j
      }
    }

    # Troca os valores e as respectivas especies na mesma operacao.
    temporario <- abundancia[i]
    abundancia[i] <- abundancia[indice_menor]
    abundancia[indice_menor] <- temporario

    temporario <- especies[i]
    especies[i] <- especies[indice_menor]
    especies[indice_menor] <- temporario
  }
}

resultado <- data.frame(especie = especies, abundancia = abundancia)
print(resultado)
stopifnot(identical(as.numeric(abundancia), c(5, 11, 17, 23, 42)))
stopifnot(identical(especies, c("E2", "E5", "E3", "E1", "E4")))
