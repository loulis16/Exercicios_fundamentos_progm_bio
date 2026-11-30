# PARTE I - SEQUENCIAL - EXERCICIO 2
# Adaptacao biologica: densidade amostral = individuos / area amostrada.
# Assume area > 0, como permitido pelo enunciado (dados validos).

individuos <- 32
area_m2 <- 80
densidade <- individuos / area_m2

cat('Individuos:', individuos, '\n')
cat('Area:', area_m2, 'm2\n')
cat('Densidade:', densidade, 'individuos/m2\n')

stopifnot(abs(densidade - 0.4) < 1e-12)
