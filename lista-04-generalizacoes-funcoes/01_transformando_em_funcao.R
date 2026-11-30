# LISTA 2 - EXERCICIO 1: Transformando algoritmo em funcao
# Retorna um data.frame ordenado por peso crescente, sem sort() / order().

ordenar_peso <- function(especie, peso) {
  n <- length(peso)
  if (length(especie) != n) stop("Vetores com tamanhos diferentes.")

  if (n > 1) {
    for (i in seq_len(n - 1)) {
      indice_menor <- i
      for (j in seq.int(i + 1, n)) {
        if (peso[j] < peso[indice_menor]) indice_menor <- j
      }
      temporario <- peso[i]
      peso[i] <- peso[indice_menor]
      peso[indice_menor] <- temporario

      temporario <- especie[i]
      especie[i] <- especie[indice_menor]
      especie[indice_menor] <- temporario
    }
  }
  data.frame(especie = especie, peso = peso)
}

especie <- c("Onca", "Anta", "Capivara", "Tamandua", "Lobo-guara")
peso <- c(75, 180, 45, 5, 25)
resultado <- ordenar_peso(especie, peso)
print(resultado)
stopifnot(identical(resultado$peso, c(5, 25, 45, 75, 180)))
