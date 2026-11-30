# PARTE III - DECISAO - EXERCICIO 9
# Exercicio 6 da lista anterior:
# temperatura > 28 E (oxigenio < 4 OU pH < 5.5).

lagoa_prioritaria <- function(temperatura, oxigenio, ph) {
  if ((temperatura > 28) && ((oxigenio < 4) || (ph < 5.5))) {
    return('Lagoa prioritaria')
  } else {
    return('Lagoa nao prioritaria')
  }
}

cat('29 C, 5 mg/L, pH 5.2:', lagoa_prioritaria(29, 5, 5.2), '\n')
cat('28 C, 3 mg/L, pH 5.0:', lagoa_prioritaria(28, 3, 5), '\n')
stopifnot(lagoa_prioritaria(29, 5, 5.2) == 'Lagoa prioritaria')
stopifnot(lagoa_prioritaria(29, 3, 6.2) == 'Lagoa prioritaria')
stopifnot(lagoa_prioritaria(28, 3, 5) == 'Lagoa nao prioritaria')
