show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, numbers, expected) {
  result <- sum_squares(numbers)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    as.vector(result) == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
