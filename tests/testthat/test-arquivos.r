arquivos_esperados <- c("config.jsonc", "corte_observado.parquet", "geracao_observada.parquet",
    "melhor_historico_geracao_sem_cortes.parquet", "melhor_historico_geracao.parquet",
    "melhor_historico_vento.parquet", "potencia_disponivel_observada.parquet", "usinas.parquet",
    "vento_observado.parquet")

describe("uri_methods", {
    it("Local", {
        local <- system.file("extdata/input", package = "weolIO")
        uri <- classifica_uri(local)

        expect_equal(unclass(uri), local)
        expect_true(inherits(uri, "uri_local"))

        arqs <- lista_arquivos(uri)
        expect_setequal(arqs, arquivos_esperados)
    })

    it("S3", {
        skip_if_no_localstack()
        s3 <- "s3://ons-pem-historico/solar/weolIO-teste"
        uri <- classifica_uri(s3)

        expect_equal(unclass(uri), s3)
        expect_true(inherits(uri, "uri_s3"))

        arqs <- lista_arquivos(uri)
        expect_setequal(arqs, arquivos_esperados)
    })
})

test_that("id_tipo_arquivo", {
    arquivos <- c("test.csv", "arq.parquet", "file.parquet.gzip")
    exts <- id_tipo_arquivo(arquivos)
    expect_equal(exts, c(".csv", ".parquet", ".parquet.gzip"))
})

test_that("split_bucket_prefix", {
    uri <- "s3://nome_do_bucket/nome/do/prefixo_teste"
    splitted <- split_bucket_prefix(uri)
    expect_equal(splitted[[1]], "s3://nome_do_bucket")
    expect_equal(splitted[[2]], "nome/do/prefixo_teste")
})
