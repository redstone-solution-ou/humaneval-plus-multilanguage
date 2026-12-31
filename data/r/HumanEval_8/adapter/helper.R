show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "digits17")), collapse = " ")
}

check <- function(c, numbers, expected) {
  result <- sum_product(numbers)
  if (!is.numeric(result) || !identical(as.numeric(result), as.numeric(expected))) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
