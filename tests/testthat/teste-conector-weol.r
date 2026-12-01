describe("conectamock_weol", {
    it("Local", {
        local <- system.file("extdata/input", package = "weolIO")
        conn_local <- conectamock_weol(local)
        expect_true(inherits(conn_local, "mock"))
        expect_equal(attr(conn_local, "uri"), structure(local, class = "uri_local"))
        expect_equal(attr(conn_local, "config"), "config.jsonc")
    })

    it("S3", {
        skip_if_no_localstack()
        s3 <- "s3://ons-pem-historico/solar/weolIO-teste"
        conn_s3 <- conectamock_weol(s3)
        expect_true(inherits(conn_s3, "mock"))
        expect_equal(attr(conn_s3, "uri"), structure(s3, class = "uri_s3"))
        expect_equal(attr(conn_s3, "config"), "config.jsonc")
    })
})
