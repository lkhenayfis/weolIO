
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
#> Tabela: melhor_historico_geracao_sem_cortes
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: melhor_historico_geracao
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int> 
#> 
#> Tabela: melhor_historico_vento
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
#> 
#> Tabela: vento_observado
#> - Conteudo:  
#> - Campos: id_fonte_observacao <string>, id_usina <string>, data_hora_observacao <datetime>, valor <float>, status <int>
```

Uma vez estabelecida a conexao com um banco, as funcoes `get_*` podem
ser utilizada para ler dados (veja `?weolio_getters`)

``` r
dataset <- get_geracao_observada(conn, id_usina = "BAACA1", data_hora_observacao = "2025-07-01")
print(dataset)
#>      id_fonte_observacao id_usina data_hora_observacao  valor status
#>                   <char>   <char>               <POSc>  <num>  <int>
#>   1:              CCEE1h   BAACA1  2025-07-01 00:00:00 24.669      0
#>   2:                  PI   BAACA1  2025-07-01 00:00:00 25.053      0
#>   3:                CCEE   BAACA1  2025-07-01 00:00:00 25.067      0
#>   4:                  PI   BAACA1  2025-07-01 00:30:00 24.228      0
#>   5:                CCEE   BAACA1  2025-07-01 00:30:00 24.270      0
#>  ---                                                                
#> 140:              CCEE1h   BAACA1  2025-07-01 23:00:00 26.164      0
#> 141:                  PI   BAACA1  2025-07-01 23:00:00 26.610      0
#> 142:                CCEE   BAACA1  2025-07-01 23:30:00 25.684      0
#> 143:              CCEE1h   BAACA1  2025-07-01 23:30:00 26.164      0
#> 144:                  PI   BAACA1  2025-07-01 23:30:00 25.654      0
```
