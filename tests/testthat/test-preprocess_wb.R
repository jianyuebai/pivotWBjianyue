test_that("preprocess_wb pivots XYYYY columns and makes year numeric", {
  data("maternal_mortality", package = "pivotWBjianyue")

  out <- preprocess_wb(maternal_mortality)

  expect_s3_class(out, "data.frame")
  expect_true(all(c("year", "maternal_mortality") %in% names(out)))
  expect_type(out$year, "double")
  expect_gt(nrow(out), nrow(maternal_mortality))
})

test_that("value_name argument renames the value column", {
  data("maternal_mortality", package = "pivotWBjianyue")

  out <- preprocess_wb(maternal_mortality, value_name = "mm_value")

  expect_true("mm_value" %in% names(out))
  expect_false("maternal_mortality" %in% names(out))
})

test_that("errors when no XYYYY columns are present", {
  bad <- data.frame(country = c("A","B"), year = c(2000, 2001))
  expect_error(preprocess_wb(bad), "No columns match")
})
