check <- function(c, num, expected) {
  result <- even_odd_count(num)
  ok <- is.numeric(result) &&
    identical(as.numeric(result), as.numeric(expected))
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
