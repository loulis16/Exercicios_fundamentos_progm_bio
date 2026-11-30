# PARTE III - DECISAO - EXERCICIO 8
# Exercicio 5 da lista anterior: temperatura > 30 OU oxigenio < 3.

avaliar_alerta <- function(temperatura, oxigenio) {
  if (temperatura > 30 || oxigenio < 3) {
    return('Alerta ambiental')
  } else {
    return('Condicoes sem alerta')
  }
}

cat('29 C, 2.6 mg/L:', avaliar_alerta(29, 2.6), '\n')
cat('30 C, 3 mg/L:', avaliar_alerta(30, 3), '\n')
stopifnot(avaliar_alerta(29, 2.6) == 'Alerta ambiental')
stopifnot(avaliar_alerta(31, 4) == 'Alerta ambiental')
stopifnot(avaliar_alerta(30, 3) == 'Condicoes sem alerta')
