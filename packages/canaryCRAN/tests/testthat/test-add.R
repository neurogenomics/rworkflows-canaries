test_that("add_nums adds numeric vectors deterministically", {
  expect_equal(add_nums(1, 2), 3)
  expect_equal(add_nums(c(1, 2), c(10, 20)), c(11, 22))
  expect_error(add_nums("a", 1))
})
