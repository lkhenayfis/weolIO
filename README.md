
<!-- README.md is generated from README.Rmd. Please edit that file -->

# weolIO

<!-- badges: start -->

[![R-CMD-check](https://github.com/lkhenayfis/weolIO/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/lkhenayfis/weolIO/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/lkhenayfis/weolIO/graph/badge.svg)](https://app.codecov.io/gh/lkhenayfis/weolIO)
<!-- badges: end -->

The goal of weolIO is to …

## Instalacao

Este pacote nao se encontra disponibilizado no CRAN, de modo que deve
ser instalado diretamente a partir do repositorio utilizando:

``` r
# Caso a biblioteca remotes nao esteja instalada, execute install.packages("remotes") primeiro
remotes::install_github("lkhenayfis/weolIO") # instalacao da versao de desenvolvimento
remotes::install_github("lkhenayfis/weolIO@*release") # instalacao da ultima versao fechada
```

## Exemplo de uso

O pacote `weolIO` funciona a base de duas funcoes, essencialmente:
`conectamock_weol` e `get_dataset`. `conectamock_weol` e necessaria para
estabelecer uma conexao com o banco, esteja ele local ou num bucket s3

``` r
# exemplo com os dados internos do pacote
conn <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
print(conn)
#> * Banco 'mock' com tabelas: 
#> 
#> Tabela: corte_observado
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: geracao_observada
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: irradiancia_prevista
#> - Conteudo:  
#> - Campos: id_modelo_nwp <string>, latitude <float>, longitude <float>, data_hora_rodada <datetime>, data_hora_previsao <datetime>, valor <float> 
#> 
#> Tabela: melhor_historico_geracao_sem_cortes
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: melhor_historico_geracao
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: potencia_disponivel_observada
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: usinas
#> - Conteudo:  
#> - Campos: id_usina <string>, latitude <float>, longitude <float>, capacidade_instalada_MW <float>, data_inicio_operacao_comercial <datetime>
```

Uma vez estabelecida a conexao com um banco, as funcoes `get_*` podem
ser utilizada para ler dados (veja `?weolio_getters`)

``` r
dataset <- get_geracao_observada(conn, id_usina = "BAUFI1", data_hora_observacao = "2025-07-01")
print(dataset)
#>      id_fonte_observacao id_usina data_hora_observacao valor status
#>                   <char>   <char>               <POSc> <num>  <int>
#>   1:                  PI   BAUFI1  2025-07-01 00:00:00     0     NA
#>   2:                  PI   BAUFI1  2025-07-01 00:30:00     0     NA
#>   3:                  PI   BAUFI1  2025-07-01 01:00:00     0     NA
#>   4:                  PI   BAUFI1  2025-07-01 01:30:00     0     NA
#>   5:                  PI   BAUFI1  2025-07-01 02:00:00     0     NA
#>  ---                                                               
#> 140:              CCEE1h   BAUFI1  2025-07-01 21:30:00   999     NA
#> 141:              CCEE1h   BAUFI1  2025-07-01 22:00:00   999     NA
#> 142:              CCEE1h   BAUFI1  2025-07-01 22:30:00   999     NA
#> 143:              CCEE1h   BAUFI1  2025-07-01 23:00:00   999     NA
#> 144:              CCEE1h   BAUFI1  2025-07-01 23:30:00   999     NA
```
