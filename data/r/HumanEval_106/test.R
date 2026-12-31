source("solution.R")

show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, n, expected) {
  result <- f(n)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(result == expected))
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}

chunk_0000 <- function() {
  check(0L, 5, c(1, 2, 6, 24, 15))
  cat("ok 0 HEP_OK_TOKEN\n")
  check(1L, 7, c(1, 2, 6, 24, 15, 720, 28))
  cat("ok 1 HEP_OK_TOKEN\n")
  check(2L, 1, c(1))
  cat("ok 2 HEP_OK_TOKEN\n")
  check(3L, 3, c(1, 2, 6))
  cat("ok 3 HEP_OK_TOKEN\n")
  check(4L, 0, numeric(0))
  cat("ok 4 HEP_OK_TOKEN\n")
  check(5L, 2, c(1, 2))
  cat("ok 5 HEP_OK_TOKEN\n")
  check(6L, 4, c(1, 2, 6, 24))
  cat("ok 6 HEP_OK_TOKEN\n")
  check(7L, 6, c(1, 2, 6, 24, 15, 720))
  cat("ok 7 HEP_OK_TOKEN\n")
  check(8L, 8, c(1, 2, 6, 24, 15, 720, 28, 40320))
  cat("ok 8 HEP_OK_TOKEN\n")
  check(9L, 10, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800))
  cat("ok 9 HEP_OK_TOKEN\n")
  check(11L, 15, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120))
  cat("ok 11 HEP_OK_TOKEN\n")
  check(13L, 12, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600))
  cat("ok 13 HEP_OK_TOKEN\n")
  check(14L, 11, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66))
  cat("ok 14 HEP_OK_TOKEN\n")
  check(15L, 9, c(1, 2, 6, 24, 15, 720, 28, 40320, 45))
  cat("ok 15 HEP_OK_TOKEN\n")
  check(16L, 19, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000, 190))
  cat("ok 16 HEP_OK_TOKEN\n")
  check(21L, 13, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91))
  cat("ok 21 HEP_OK_TOKEN\n")
  check(22L, 18, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153, 6402373705728000))
  cat("ok 22 HEP_OK_TOKEN\n")
  check(28L, 16, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000))
  cat("ok 28 HEP_OK_TOKEN\n")
  check(32L, 17, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200, 120, 20922789888000, 153))
  cat("ok 32 HEP_OK_TOKEN\n")
  check(33L, 14, c(1, 2, 6, 24, 15, 720, 28, 40320, 45, 3628800, 66, 479001600, 91, 87178291200))
  cat("ok 33 HEP_OK_TOKEN\n")
}

chunk_0000()
cat("OK\n")
