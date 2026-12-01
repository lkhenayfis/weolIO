describe("write_dataset", {
    it("Local", {
        path_local <- tempdir()
        write_dataset(mtcars, "mtcars_test.csv", path_local)
        dt <- fread(file.path(path_local, "mtcars_test.csv"))
        expect_equal(dt, as.data.table(mtcars))

        expect_error(write_dataset(mtcars, "mtcars_test.extnaosuportada", path_local))
    })

    it("S3", {
        skip_if_no_localstack()
        path_s3 <- "s3://ons-pem-historico/solar"
        write_dataset(mtcars, "teste.csv", path_s3)
        dt_s3 <- aws.s3::s3read_using(fread, object = "solar/teste.csv",
            bucket = "ons-pem-historico", opts = dbinterface::s3_endpoint_opts())
        expect_equal(dt_s3, as.data.table(mtcars))
    })
})
