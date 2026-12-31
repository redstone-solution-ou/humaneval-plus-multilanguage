source("solution.R")

show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, n, expected) {
  result <- prime_fib(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}

chunk_0000 <- function() {
  check(0L, 1, 2)
  cat("ok 0 HEP_OK_TOKEN\n")
  check(1L, 2, 3)
  cat("ok 1 HEP_OK_TOKEN\n")
  check(2L, 3, 5)
  cat("ok 2 HEP_OK_TOKEN\n")
  check(3L, 4, 13)
  cat("ok 3 HEP_OK_TOKEN\n")
  check(4L, 5, 89)
  cat("ok 4 HEP_OK_TOKEN\n")
  check(5L, 6, 233)
  cat("ok 5 HEP_OK_TOKEN\n")
  check(6L, 7, 1597)
  cat("ok 6 HEP_OK_TOKEN\n")
  check(7L, 8, 28657)
  cat("ok 7 HEP_OK_TOKEN\n")
  check(8L, 9, 514229)
  cat("ok 8 HEP_OK_TOKEN\n")
  check(9L, 10, 433494437)
  cat("ok 9 HEP_OK_TOKEN\n")
  check(10L, 11, 2971215073)
  cat("ok 10 HEP_OK_TOKEN\n")
}

chunk_0000()
cat("OK\n")
