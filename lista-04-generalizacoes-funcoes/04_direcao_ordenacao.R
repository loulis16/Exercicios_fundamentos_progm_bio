# LISTA 2 - EXERCICIO 4: Escolher ordenacao crescente ou decrescente
# Se decrescente = TRUE, o maior valor vem primeiro.
# Se decrescente = FALSE, o menor valor vem primeiro.

ordenar_dados <- function(especie, abundancia, area, criterio, decrescente) {
  n <- length(especie)
  if (length(abundancia) != n || length(area) != n) {
    stop("Os tres vetores devem ter o mesmo tamanho.")
  }
  if (length(criterio) != 1 || !(criterio %in% c("abundancia", "area"))) {
    stop("Criterio invalido.")
  }
  if (length(decrescente) != 1 || is.na(decrescente) || !is.logical(decrescente)) {
    stop("decrescente deve ser TRUE ou FALSE.")
  }

  if (n > 1) {
    for (i in seq_len(n - 1)) {
      escolhido <- i
      for (j in seq.int(i + 1, n)) {
        if (criterio == "abundancia") {
          valor_j <- abundancia[j]
          valor_escolhido <- abundancia[escolhido]
        } else {
          valor_j <- area[j]
          valor_escolhido <- area[escolhido]
        }

        if (decrescente) {
          melhor <- valor_j > valor_escolhido
        } else {
          melhor <- valor_j < valor_escolhido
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

cat("Abundancia crescente (decrescente = FALSE):\n")
resultado_crescente <- ordenar_dados(especie, abundancia, area, "abundancia", FALSE)
print(resultado_crescente)
cat("Abundancia decrescente (decrescente = TRUE):\n")
resultado_decrescente <- ordenar_dados(especie, abundancia, area, "abundancia", TRUE)
print(resultado_decrescente)
cat("Area crescente:\n")
resultado_area <- ordenar_dados(especie, abundancia, area, "area", FALSE)
print(resultado_area)
stopifnot(identical(resultado_crescente$abundancia, c(2, 4, 7, 11, 18)))
stopifnot(identical(resultado_decrescente$abundancia, c(18, 11, 7, 4, 2)))
stopifnot(identical(resultado_area$area, c(80, 200, 300, 500, 1500)))
