source("solution.R")

show_value <- function(x) {
  if (is.numeric(x) && length(x) == 1L) {
    format(x, digits = 17, scientific = FALSE)
  } else {
    paste(deparse(x), collapse = " ")
  }
}

check <- function(c, n, expected) {
  result <- starts_one_ends(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    as.vector(result) == expected
  if (!ok) {
    stop(sprintf(
      "case %d: starts_one_ends(%s) returned %s, expected %s",
      c, show_value(n), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}

chunk_0000 <- function() {
  check(0L, 1, 1)
  cat("ok 0 HEP_OK_TOKEN\n")
  check(1L, 2, 18)
  cat("ok 1 HEP_OK_TOKEN\n")
  check(2L, 3, 180)
  cat("ok 2 HEP_OK_TOKEN\n")
  check(3L, 4, 1800)
  cat("ok 3 HEP_OK_TOKEN\n")
  check(4L, 5, 18000)
  cat("ok 4 HEP_OK_TOKEN\n")
  check(5L, 6, 180000)
  cat("ok 5 HEP_OK_TOKEN\n")
  check(6L, 10, 1800000000)
  cat("ok 6 HEP_OK_TOKEN\n")
  check(7L, 12, 180000000000)
  cat("ok 7 HEP_OK_TOKEN\n")
  check(8L, 15, 180000000000000)
  cat("ok 8 HEP_OK_TOKEN\n")
  check(11L, 8, 18000000)
  cat("ok 11 HEP_OK_TOKEN\n")
  check(16L, 14, 18000000000000)
  cat("ok 16 HEP_OK_TOKEN\n")
  check(19L, 13, 1800000000000)
  cat("ok 19 HEP_OK_TOKEN\n")
  check(20L, 9, 180000000)
  cat("ok 20 HEP_OK_TOKEN\n")
  check(25L, 7, 1800000)
  cat("ok 25 HEP_OK_TOKEN\n")
  check(28L, 16, 1800000000000000)
  cat("ok 28 HEP_OK_TOKEN\n")
  check(33L, 11, 18000000000)
  cat("ok 33 HEP_OK_TOKEN\n")
}

chunk_0000()
cat("OK\n")
