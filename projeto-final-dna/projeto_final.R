# Execute a partir da pasta do projeto:
#   Rscript projeto_final.R
# Ou indique outro CSV como argumento:
#   Rscript projeto_final.R dados/outras_amostras.csv

source("funcoes.R", encoding = "UTF-8")

argumentos <- commandArgs(trailingOnly = TRUE)
arquivo_entrada <- if (length(argumentos) >= 1) {
  argumentos[1]
} else {
  "dados/amostras_exemplo.csv"
}

dados <- read.csv(arquivo_entrada, stringsAsFactors = FALSE)

# Classificacao pelos limites didaticos e ordenacao manual.
resultado <- classificar_amostras(dados)
resultado <- ordenar_amostras(resultado)

# Apresentacao dos resultados.
cat("\nCLASSIFICACAO DE AMOSTRAS DE DNA\n")
cat("Criterios: concentracao >= 20 ng/uL e A260/A280 entre 1.7 e 1.9.\n\n")
print(resultado, row.names = FALSE)

quantidade_elegiveis <- 0
for (i in seq_len(nrow(resultado))) {
  if (resultado$elegivel[i]) {
    quantidade_elegiveis <- quantidade_elegiveis + 1
  }
}

cat("\nTotal de amostras:", nrow(resultado), "\n")
cat("Elegiveis:", quantidade_elegiveis, "\n")
cat("Para reavaliacao:", nrow(resultado) - quantidade_elegiveis, "\n")

arquivo_saida <- "resultado_classificacao.csv"
write.csv(resultado, arquivo_saida, row.names = FALSE, fileEncoding = "UTF-8")
cat("\nTabela salva em:", arquivo_saida, "\n")
