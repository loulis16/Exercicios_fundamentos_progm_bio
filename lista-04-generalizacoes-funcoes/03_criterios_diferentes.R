# LISTA 2 - EXERCICIO 3: Ordenacao por criterios diferentes
# Regra: abundancia em ordem decrescente; area em ordem crescente.

ordenar_dados <- function(especie, abundancia, area, criterio) {
  n <- length(especie)
  if (length(abundancia) != n || length(area) != n) {
    stop("Os tres vetores devem ter o mesmo tamanho.")
  }
  if (length(criterio) != 1 || !(criterio %in% c("abundancia", "area"))) {
    stop("Use criterio = 'abundancia' ou 'area'.")
  }

  if (n > 1) {
    for (i in seq_len(n - 1)) {
      escolhido <- i
      for (j in seq.int(i + 1, n)) {
        if (criterio == "abundancia") {
          melhor <- abundancia[j] > abundancia[escolhido]
        } else {
          melhor <- area[j] < area[escolhido]
        }
        if (melhor) escolhido <- j
      }
      tmp <- especie[i]
      especie[i] <- especie[escolhido]
      especie[escolhido] <- tmp

      tmp <- abundancia[i]
      abundancia[i] <- abundancia[escolhido]
      abundancia[escolhido] <- tmp

      tmp <- area[i]
      area[i] <- area[escolhido]
      area[escolhido] <- tmp
    }
  }
  data.frame(especie = especie, abundancia = abundancia, area = area)
}

especie <- c("Onca", "Anta", "Capivara", "Tamandua", "Lobo-guara")
abundancia <- c(4, 2, 18, 7, 11)
area <- c(300, 1500, 200, 80, 500)

cat("Por abundancia (decrescente):\n")
resultado_abundancia <- ordenar_dados(especie, abundancia, area, "abundancia")
print(resultado_abundancia)
cat("Por area (crescente):\n")
resultado_area <- ordenar_dados(especie, abundancia, area, "area")
print(resultado_area)
stopifnot(identical(resultado_abundancia$abundancia, c(18, 11, 7, 4, 2)))
stopifnot(identical(resultado_area$area, c(80, 200, 300, 500, 1500)))
