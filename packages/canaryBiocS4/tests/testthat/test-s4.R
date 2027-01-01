test_that("CanaryObj S4 construction, validity, and score work", {
  obj <- CanaryObj(c(2, 4, 6))
  expect_s4_class(obj, "CanaryObj")
  expect_equal(BiocGenerics::score(obj), 4)
  expect_error(CanaryObj(c(1, NA_real_)))
})
