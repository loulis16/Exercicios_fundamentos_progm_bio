# LISTA 1 - EXERCICIO 4: Ordenar por massa sem separar especie de peso
# Adotada ordem crescente, pois o enunciado nao determina o sentido.

especie <- c("Onca", "Anta", "Capivara", "Tamandua", "Lobo-guara")
peso <- c(75, 180, 45, 5, 25)
n <- length(peso)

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

resultado <- data.frame(especie = especie, peso = peso)
print(resultado)
stopifnot(identical(peso, c(5, 25, 45, 75, 180)))
stopifnot(identical(especie, c("Tamandua", "Lobo-guara", "Capivara", "Onca", "Anta")))
