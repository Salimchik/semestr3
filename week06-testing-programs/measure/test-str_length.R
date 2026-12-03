library(stringr)
library(testthat)

test_that("measures ordinary and empty strings", {
  expect_equal(str_length("river"), 5)
  expect_equal(str_length(""), 0)
})

test_that("counts whitespace and punctuation", {
  expect_equal(str_length(" a b "), 5)
  expect_equal(str_length("hi!"), 3)
})

test_that("counts Unicode code points", {
  expect_equal(str_length("\U0001F680"), 1)
  expect_equal(str_length("e\u0301"), 2)
})

test_that("returns one length per string in input order", {
  words <- c("river", "a", "map")
  expect_equal(str_length(words), c(5, 1, 3))
})

test_that("preserves missing values in place", {
  words <- c("leaf", NA, "")
  expect_equal(str_length(words), c(4, NA, 0))
})