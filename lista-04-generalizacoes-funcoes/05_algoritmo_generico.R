# LISTA 2 - EXERCICIO 5: Funcao generica para ordenar dados
# 'dados' e um data.frame; 'criterio' e QUALQUER vetor numerico
# com um valor por linha de 'dados'.
# A funcao troca as linhas inteiras para preservar correspondencias.

ordenar <- function(dados, criterio, decrescente = FALSE) {
  if (!is.data.frame(dados)) stop("dados deve ser um data.frame.")
  n <- nrow(dados)
  if (!is.numeric(criterio) || length(criterio) != n || anyNA(criterio)) {
    stop("criterio deve ser numerico, sem NA, e ter uma entrada por linha.")
  }
  if (length(decrescente) != 1 || is.na(decrescente) || !is.logical(decrescente)) {
    stop("decrescente deve ser TRUE ou FALSE.")
  }

  if (n > 1) {
    for (i in seq_len(n - 1)) {
      escolhido <- i
      for (j in seq.int(i + 1, n)) {
        if (decrescente) {
          melhor <- criterio[j] > criterio[escolhido]
        } else {
          melhor <- criterio[j] < criterio[escolhido]
        }
        if (melhor) escolhido <- j
      }

      # Atualiza tambem os criterios para continuarem alinhados aos dados.
      tmp_criterio <- criterio[i]
      criterio[i] <- criterio[escolhido]
      criterio[escolhido] <- tmp_criterio

      tmp_linha <- dados[i, , drop = FALSE]
      dados[i, ] <- dados[escolhido, ]
      dados[escolhido, ] <- tmp_linha
    }
  }
  rownames(dados) <- NULL
  dados
}

# As colunas sao mantidas juntas em todas as trocas.
dados <- data.frame(
  especie = c("Onca", "Anta", "Capivara", "Tamandua", "Lobo-guara"),
  abundancia = c(4, 2, 18, 7, 11),
  area = c(300, 1500, 200, 80, 500)
)

cat("Abundancia decrescente:\n")
por_abundancia <- ordenar(dados, criterio = dados$abundancia, decrescente = TRUE)
print(por_abundancia)
cat("Area crescente:\n")
por_area <- ordenar(dados, criterio = dados$area, decrescente = FALSE)
print(por_area)

# O criterio pode ser qualquer vetor numerico, mesmo fora do data.frame.
indice <- c(2.5, 4.0, 1.3, 3.0, 2.0)
cat("Indice externo crescente:\n")
por_indice <- ordenar(dados, criterio = indice)
print(por_indice)

stopifnot(identical(por_abundancia$abundancia, c(18, 11, 7, 4, 2)))
stopifnot(identical(por_area$area, c(80, 200, 300, 500, 1500)))
stopifnot(identical(por_indice$especie,
                    c("Capivara", "Lobo-guara", "Onca", "Tamandua", "Anta")))
