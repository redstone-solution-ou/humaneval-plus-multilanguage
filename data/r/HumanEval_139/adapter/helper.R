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
