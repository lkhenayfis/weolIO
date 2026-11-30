uri_s3 <- "s3://ons-pem-historico/solar/weolIO-teste"
chave_listada <- "solar/weolIO-teste/usinas.parquet"

isola_config_s3 <- function(env = parent.frame()) {
    withr::local_options(list(
        dbinterface.s3.endpoint = NULL,
        dbinterface.s3.region = NULL,
        dbinterface.s3.use_https = NULL
    ), .local_envir = env)
    withr::local_envvar(c(AWS_S3_ENDPOINT = NA), .local_envir = env)
}

configura_endpoint_s3 <- function(env = parent.frame()) {
    withr::local_options(list(
        dbinterface.s3.endpoint = "127.0.0.1:4566",
        dbinterface.s3.region = "",
        dbinterface.s3.use_https = FALSE
    ), .local_envir = env)
}

grava_chamadas_get_bucket <- function(env = parent.frame()) {
    rec <- new.env()
    local_mocked_bindings(
        get_bucket = function(...) {
            rec$listagem <- list(...)
            list(list(Key = chave_listada))
        },
        .package = "aws.s3",
        .env = env
    )
    rec
}

opts_configuradas <- list(base_url = "127.0.0.1:4566", region = "", use_https = FALSE)

test_that("Listagem s3 nao configurada chama get_bucket com dois argumentos posicionais", {

    skip_if_not_installed("aws.s3")
    isola_config_s3()
    rec <- grava_chamadas_get_bucket()

    out <- lista_arquivos(classifica_uri(uri_s3))

    expect_identical(rec$listagem, list("s3://ons-pem-historico", "solar/weolIO-teste"))
    expect_equal(out, "usinas.parquet")
})

test_that("Listagem s3 configurada repassa endpoint, region e use_https", {

    skip_if_not_installed("aws.s3")
    isola_config_s3()
    configura_endpoint_s3()
    rec <- grava_chamadas_get_bucket()

    lista_arquivos(classifica_uri(uri_s3))

    expect_identical(
        rec$listagem,
        c(list("s3://ons-pem-historico", "solar/weolIO-teste"), opts_configuradas)
    )
})
