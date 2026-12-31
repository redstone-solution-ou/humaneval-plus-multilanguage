source("solution.R")

show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, n, expected) {
  result <- special_factorial(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: special_factorial(%s) returned %s, expected %s",
      c, show_value(n), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}

chunk_0000 <- function() {
  check(0L, 4, 288)
  cat("ok 0 HEP_OK_TOKEN\n")
  check(1L, 5, 34560)
  cat("ok 1 HEP_OK_TOKEN\n")
  check(2L, 7, 125411328000)
  cat("ok 2 HEP_OK_TOKEN\n")
  check(3L, 1, 1)
  cat("ok 3 HEP_OK_TOKEN\n")
  check(4L, 2, 2)
  cat("ok 4 HEP_OK_TOKEN\n")
  check(5L, 3, 12)
  cat("ok 5 HEP_OK_TOKEN\n")
  check(6L, 6, 24883200)
  cat("ok 6 HEP_OK_TOKEN\n")
  check(7L, 8, 5056584744960000)
  cat("ok 7 HEP_OK_TOKEN\n")
}

chunk_0000()
cat("OK\n")
