# Testes simples. Execute a partir da pasta principal:
#   Rscript testes.R

source("funcoes.R", encoding = "UTF-8")

amostras <- read.csv("dados/amostras_exemplo.csv", stringsAsFactors = FALSE)
resultado <- ordenar_amostras(classificar_amostras(amostras))

# 6 amostras satisfazem ambos os criterios e aparecem primeiro.
stopifnot(sum(resultado$elegivel) == 6)
stopifnot(all(resultado$elegivel[1:6]))
stopifnot(!any(resultado$elegivel[7:10]))
stopifnot(identical(resultado$id[1:6],
                    c("A05", "A01", "A07", "A09", "A04", "A10")))
stopifnot(identical(resultado$id[7:10],
                    c("A03", "A06", "A02", "A08")))

# Confirmar que os dados permanecem ligados ao identificador nas trocas.
stopifnot(resultado$concentracao[1] == 82)
stopifnot(resultado$pureza[1] == 1.79)
stopifnot(resultado$id[4] == "A09" && resultado$pureza[4] == 1.90)

# Teste com valores exatamente nos limites e valores abaixo deles.
caso_limite <- data.frame(
  id = c("B01", "B02", "B03", "B04"),
  concentracao = c(20, 40, 19.99, 25),
  pureza = c(1.70, 1.90, 1.80, 1.91)
)
resultado_limite <- ordenar_amostras(classificar_amostras(caso_limite))
stopifnot(identical(resultado_limite$id, c("B02", "B01", "B04", "B03")))
stopifnot(sum(resultado_limite$elegivel) == 2)

# Testar que um arquivo com concentracao negativa seria rejeitado.
caso_invalido <- data.frame(id = "C01", concentracao = -3, pureza = 1.80)
erro_detectado <- FALSE
tryCatch(
  classificar_amostras(caso_invalido),
  error = function(e) { erro_detectado <<- TRUE }
)
stopifnot(erro_detectado)

cat("Todos os testes automatizados passaram.\n")
