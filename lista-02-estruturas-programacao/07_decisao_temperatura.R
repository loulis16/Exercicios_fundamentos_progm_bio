# PARTE III - DECISAO - EXERCICIO 7
# Exercicio 1 da lista anterior: temperatura da agua.

classificar_temperatura <- function(temperatura) {
  if (temperatura > 25) {
    return('Temperatura elevada')
  } else {
    return('Temperatura dentro do limite')
  }
}

cat('27 C:', classificar_temperatura(27), '\n')
cat('25 C:', classificar_temperatura(25), '\n')
stopifnot(classificar_temperatura(27) == 'Temperatura elevada')
stopifnot(classificar_temperatura(25) == 'Temperatura dentro do limite')
