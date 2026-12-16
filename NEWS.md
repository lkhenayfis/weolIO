# weolIO 0.4.1

## Bug fixes

* Deixa de exportar `get_pkg_logger()`, evitando conflito com acesso ao logger nos pacotes downstream

# weolIO 0.4.0

## Breaking changes

* Remove as funcoes `get_irradiancia_observada` e `get_irradiancia_prevista` e os schemas
  `get_schema_irradiancia_observada` e `get_schema_irradiancia_prevista`; o pacote passa a suportar
  apenas as tabelas de geracao eolica

## New features

* Add suporte a tabelas de vento observado com multiplas fontes no pacote
* Listagem de arquivos em buckets S3 passa a respeitar o endpoint configurado via
  `dbinterface::use_s3_endpoint()`

## Misc

* Substitui o banco mock de `inst/extdata/input` pelos parquets de geracao eolica do weol-mh e
  remove `inst/extdata/output`
* Eleva versao minima de `dbinterface` para 0.11.1, que corrige a leitura de parquets, e fixa
  `Remotes` em `lkhenayfis/dbinterface@v0.11.1`
* Add `withr` e `arrow` aos Suggests
* Testes de S3 passam a rodar contra um mock LocalStack (`dev/localstack`); sem o container eles
  sao pulados, e `WEOLIO_REQUIRE_LOCALSTACK=true` transforma a ausencia em erro
* CI de cobertura sobe o LocalStack antes dos testes; os segredos AWS revogados saem dos workflows

# weolIO 0.3.1

* Fork do pfvIO -> weolIO renomeando funcoes e metadados

# pfvIO 0.3.1

## Misc

* Passa a exportar funcoes `get_model_artifact`, `write_model_artifact` e `write_dataset`
* Inclui paginas de documentacao faltantes destas funcoes

# pfvIO 0.3

## New features

* Add funcao `get_model_artifact` para leitura de artefatos salvos previamente
* Add funcoes de escrita `write_model_artifact` e `write_dataset` para salvar tanto artefatos quanto
  dados gerados
* Add suporte a leitura de irradiancia_observada

# pfvIO 0.2.2

## Misc

* Eleva versao minima de `dbinterface` para 0.8.2, que resolve bug na leitura de parquets gerados
  por fora do R

# pfvIO 0.2.1

## Misc

* Muda dependencia `dbrenovaveis`, pacote nao mais em desenvolvimento, para seu sucessor
  `dbinterface`
* Depreca funcao `get_dataset()`; cada aplicacao vai ler dados diferentes de formas diferentes, de
  modo que deverao criar suas proprias `get_dataset()`s

# pfvIO 0.2

## New features

* Adiciona suporte a arquivos `json[c]` nos bancos mock e incui uma `get_config()` para acessa-lo

# pfvIO 0.1

Funcionalidades De Input/Output Para O Modelo De Previsão De Geracao Solar Fotovoltaica
