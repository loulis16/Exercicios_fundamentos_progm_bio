# Execute na pasta principal deste repositorio: Rscript executar_todos.R
# Cada arquivo contem testes stopifnot() para valores escolhidos.

arquivos <- c(
  '01_sequencial_partes_numero.R',
  '02_sequencial_densidade.R',
  '03_sequencial_termo_leibniz.R',
  '04_repeticao_contagem_peixes.R',
  '05_repeticao_numeros_primos.R',
  '06_repeticao_serie_50_termos.R',
  '07_decisao_temperatura.R',
  '08_decisao_alerta_ambiental.R',
  '09_decisao_lagoa_prioritaria.R'
)
for (arquivo in arquivos) {
  cat('\n=== Executando:', arquivo, '===\n')
  source(arquivo, encoding = 'UTF-8', local = new.env(parent = globalenv()))
}
cat('\nTodos os scripts foram carregados sem falha dos testes.\n')
