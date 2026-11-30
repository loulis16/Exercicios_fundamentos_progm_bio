# Projeto final - Fundamentos de Programacao
# Classificacao e priorizacao de amostras de DNA
# Os limites abaixo representam um exemplo DIDATICO, nao um protocolo universal.

validar_dados <- function(dados) {
  colunas <- c("id", "concentracao", "pureza")

  if (!all(colunas %in% names(dados))) {
    stop("A tabela precisa ter as colunas: id, concentracao e pureza.")
  }
  if (nrow(dados) == 0) {
    stop("A tabela de amostras esta vazia.")
  }
  if (!is.numeric(dados$concentracao) || !is.numeric(dados$pureza)) {
    stop("Concentracao e pureza devem ser numeros.")
  }
  if (anyNA(dados[, colunas])) {
    stop("Os dados nao podem conter valores ausentes.")
  }
  if (any(dados$concentracao < 0) || any(dados$pureza <= 0)) {
    stop("Concentracao nao pode ser negativa; pureza deve ser positiva.")
  }
  return(TRUE)
}

classificar_amostras <- function(dados,
                                limite_concentracao = 20,
                                limite_pureza_inferior = 1.7,
                                limite_pureza_superior = 1.9) {
  validar_dados(dados)

  n <- nrow(dados)
  dados$elegivel <- rep(FALSE, n)
  dados$situacao <- rep("", n)

  # Um laco percorre cada amostra e testa condicoes logicas.
  for (i in seq_len(n)) {
    tem_concentracao <- dados$concentracao[i] >= limite_concentracao
    tem_pureza <- dados$pureza[i] >= limite_pureza_inferior &&
                  dados$pureza[i] <= limite_pureza_superior

    if (tem_concentracao && tem_pureza) {
      dados$elegivel[i] <- TRUE
      dados$situacao[i] <- "Elegivel pelos criterios adotados"
    } else if (!tem_concentracao && !tem_pureza) {
      dados$situacao[i] <- "Reavaliar concentracao e pureza"
    } else if (!tem_concentracao) {
      dados$situacao[i] <- "Reavaliar concentracao"
    } else {
      dados$situacao[i] <- "Reavaliar pureza"
    }
  }

  return(dados)
}

# Uma linha tem prioridade sobre outra se:
# 1) for elegivel e a outra nao; ou
# 2) as duas tiverem a mesma elegibilidade e sua concentracao for maior.
tem_prioridade <- function(dados, indice_a, indice_b) {
  if (dados$elegivel[indice_a] && !dados$elegivel[indice_b]) {
    return(TRUE)
  }
  if (!dados$elegivel[indice_a] && dados$elegivel[indice_b]) {
    return(FALSE)
  }
  return(dados$concentracao[indice_a] > dados$concentracao[indice_b])
}

# Ordenacao manual por comparacoes e trocas: sem sort() nem order().
# As trocas sao feitas entre linhas completas, para preservar os pares de dados.
ordenar_amostras <- function(dados) {
  n <- nrow(dados)
  if (n < 2) {
    return(dados)
  }

  for (i in seq_len(n - 1)) {
    for (j in seq.int(i + 1, n)) {
      if (tem_prioridade(dados, j, i)) {
        temporaria <- dados[i, ]
        dados[i, ] <- dados[j, ]
        dados[j, ] <- temporaria
      }
    }
  }

  rownames(dados) <- NULL
  return(dados)
}
