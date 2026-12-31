show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, n, expected) {
  result <- tri(n)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
