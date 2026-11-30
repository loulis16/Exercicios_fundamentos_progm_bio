# LISTA 1 - EXERCICIO 5: Funcao para ordenar por abundancia ou area
# Abundancia: maior primeiro. Area: menor primeiro.
# Selection sort: todos os vetores sao trocados juntos.

ordenar_dados <- function(especie, abundancia, area, criterio) {
  n <- length(especie)
  if (length(abundancia) != n || length(area) != n) {
    stop("Os vetores precisam ter o mesmo comprimento.")
  }
  if (length(criterio) != 1 || !(criterio %in% c("abundancia", "area"))) {
    stop("Criterio deve ser 'abundancia' ou 'area'.")
  }

  if (n > 1) {
    for (i in seq_len(n - 1)) {
      indice_escolhido <- i
      for (j in seq.int(i + 1, n)) {
        if (criterio == "abundancia") {
          trocar <- abundancia[j] > abundancia[indice_escolhido]
        } else {
          trocar <- area[j] < area[indice_escolhido]
        }
        if (trocar) indice_escolhido <- j
      }

      temporario <- especie[i]
      especie[i] <- especie[indice_escolhido]
      especie[indice_escolhido] <- temporario

      temporario <- abundancia[i]
      abundancia[i] <- abundancia[indice_escolhido]
      abundancia[indice_escolhido] <- temporario

      temporario <- area[i]
      area[i] <- area[indice_escolhido]
      area[indice_escolhido] <- temporario
    }
  }
  data.frame(especie = especie, abundancia = abundancia, area = area)
}

especie <- c("Onca", "Anta", "Capivara", "Tamandua", "Lobo-guara")
abundancia <- c(4, 2, 18, 7, 11)
area <- c(300, 1500, 200, 80, 500)

cat("Maior abundancia primeiro:\n")
por_abundancia <- ordenar_dados(especie, abundancia, area, "abundancia")
print(por_abundancia)
cat("Menor area primeiro:\n")
por_area <- ordenar_dados(especie, abundancia, area, "area")
print(por_area)

stopifnot(identical(por_abundancia$abundancia, c(18, 11, 7, 4, 2)))
stopifnot(identical(por_area$area, c(80, 200, 300, 500, 1500)))
