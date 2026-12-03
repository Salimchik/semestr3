library(testthat)
source("believe.R")

test_that("summarizes ordinary scores", {
  result <- summarize_scores(c(90, 70, 50, 30))
  expected <- data.frame(
    submitted = 4,
    missing = 0,
    passed = 2,
    pass_rate = 50,
    average = 60
  )
  
  expect_equal(result, expected)
})

test_that("includes scores equal to a custom pass mark", {
  result <- summarize_scores(c(0, 75, 100), pass_mark = 75)
  
  expect_equal(result$passed, 2)
  expect_equal(result$pass_rate, 200 / 3)
})

test_that("excludes missing scores from calculations", {
  result <- summarize_scores(c(90, NA, 30, NaN))
  expected <- data.frame(
    submitted = 2,
    missing = 2,
    passed = 1,
    pass_rate = 50,
    average = 60
  )
  
  expect_equal(result, expected)
})

test_that("handles inputs with no recorded scores", {
  empty_result <- summarize_scores(numeric(0))
  missing_result <- summarize_scores(c(NA_real_, NA_real_))
  
  expected <- data.frame(
    submitted = 0,
    missing = 0,
    passed = 0,
    pass_rate = NA_real_,
    average = NA_real_
  )
  
  expect_equal(empty_result, expected)
  
  expected$missing <- 2
  expect_equal(missing_result, expected)
})

test_that("rejects scores of the wrong type or shape", {
  expect_error(summarize_scores(c("70", "80")), "numeric vector")
  expect_error(summarize_scores(matrix(c(70, 80))), "numeric vector")
})

test_that("rejects scores outside the allowed range", {
  expect_error(summarize_scores(c(-1, 80)), "between 0 and 100")
  expect_error(summarize_scores(c(60, 101)), "between 0 and 100")
  expect_error(summarize_scores(c(60, Inf)), "between 0 and 100")
})

test_that("rejects invalid pass marks", {
  expect_error(summarize_scores(c(60, 80), pass_mark = c(50, 60)), "pass_mark")
  expect_error(summarize_scores(c(60, 80), pass_mark = NA_real_), "pass_mark")
  expect_error(summarize_scores(c(60, 80), pass_mark = 101), "pass_mark")
  expect_error(summarize_scores(c(60, 80), pass_mark = "60"), "pass_mark")
})