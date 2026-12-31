check <- function(c, number, need, remaining, expected) {
  result <- eat(number, need, remaining)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(as.vector(result) == expected)
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
