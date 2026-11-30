# estes testes sao propositalmente muito simples, uma vez que a parte de validacao ja e testada
# de forma dedicada e o backend `dbinterface` tambem e exaustivamente testado por si so

test_that("get_usinas -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_usinas(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "usinas", id_usina = "BAACA1")
    )
})

test_that("get_usinas -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_usinas(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "usinas", id_usina = "BAACA1")
    )
})

test_that("get_corte_observado -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_corte_observado(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "corte_observado", id_usina = "BAACA1")
    )
})

test_that("get_corte_observado -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_corte_observado(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "corte_observado", id_usina = "BAACA1")
    )
})

test_that("get_geracao_observada -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_geracao_observada(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "geracao_observada", id_usina = "BAACA1")
    )
})

test_that("get_geracao_observada -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_geracao_observada(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "geracao_observada", id_usina = "BAACA1")
    )
})

test_that("get_vento_observado -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_vento_observado(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "vento_observado", id_usina = "BAACA1")
    )
})

test_that("get_vento_observado -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_vento_observado(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "vento_observado", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_geracao_sem_cortes -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_melhor_historico_geracao_sem_cortes(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "melhor_historico_geracao_sem_cortes", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_geracao_sem_cortes -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_melhor_historico_geracao_sem_cortes(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "melhor_historico_geracao_sem_cortes", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_geracao -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_melhor_historico_geracao(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "melhor_historico_geracao", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_geracao -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_melhor_historico_geracao(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "melhor_historico_geracao", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_vento -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_melhor_historico_vento(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "melhor_historico_vento", id_usina = "BAACA1")
    )
})

test_that("get_melhor_historico_vento -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_melhor_historico_vento(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "melhor_historico_vento", id_usina = "BAACA1")
    )
})

test_that("get_potencia_disponivel_observada -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    dt <- get_potencia_disponivel_observada(conn_local, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_local, "potencia_disponivel_observada", id_usina = "BAACA1")
    )
})

test_that("get_potencia_disponivel_observada -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    dt <- get_potencia_disponivel_observada(conn_s3, id_usina = "BAACA1")
    expect_identical(
        dt,
        dbinterface::getfromdb(conn_s3, "potencia_disponivel_observada", id_usina = "BAACA1")
    )
})

test_that("get_config -- Local", {
    conn_local <- conectamock_weol(system.file("extdata/input", package = "weolIO"))
    config_local <- get_config(conn_local)
    expect_identical(config_local$mode, "train")
    expect_identical(config_local$ids_usinas, list("BAACA1"))
    expect_true("consistencia" %in% names(config_local))
})

test_that("get_config -- S3", {
    skip_if_no_localstack()
    conn_s3 <- conectamock_weol("s3://ons-pem-historico/solar/weolIO-teste")
    config_s3 <- get_config(conn_s3)
    expect_identical(config_s3$mode, "train")
    expect_identical(config_s3$ids_usinas, list("BAACA1"))
    expect_true("consistencia" %in% names(config_s3))
})

test_that("get|write_model_artifact -- Local", {
    path_local <- tempdir()

    write_model_artifact(mtcars, "teste", path_local)
    prova <- get_model_artifact("teste", path_local)
    expect_equal(prova, mtcars)
})

test_that("get|write_model_artifact -- S3", {
    skip_if_no_localstack()
    path_s3 <- "s3://ons-pem-historico/solar/"

    write_model_artifact(mtcars, "teste", path_s3)
    prova <- get_model_artifact("teste", path_s3)
    expect_equal(prova, mtcars)
})
