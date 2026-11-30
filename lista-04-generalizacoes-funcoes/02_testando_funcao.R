# LISTA 2 - EXERCICIO 2: Reutilizar ordenar_peso com novos vetores
# A funcao e definida de novo para este arquivo funcionar de modo isolado.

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

# Teste proposto no enunciado
especie <- c("Jaguatirica", "Veado", "Queixada", "Tatu", "Ariranha", "Paca")
peso <- c(14, 65, 32, 4, 20, 8)
resultado_1 <- ordenar_peso(especie, peso)
cat("Dados do enunciado:\n")
print(resultado_1)
stopifnot(identical(resultado_1$peso, c(4, 8, 14, 20, 32, 65)))
stopifnot(identical(resultado_1$especie,
                    c("Tatu", "Paca", "Jaguatirica", "Ariranha", "Queixada", "Veado")))

# Teste adicional criado para verificar reutilizacao da funcao
especie_teste <- c("Gaviao", "Cutia", "Sapo", "Tatu")
peso_teste <- c(5, 3, 1, 4)
resultado_2 <- ordenar_peso(especie_teste, peso_teste)
cat("Dados criados para o teste:\n")
print(resultado_2)
stopifnot(identical(resultado_2$peso, c(1, 3, 4, 5)))
