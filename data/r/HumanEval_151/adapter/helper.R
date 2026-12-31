check <- function(c, numbers, expected) {
  result <- double_the_difference(numbers)
  ok <- is.numeric(result) && length(result) == 1L && isTRUE(as.vector(result == expected))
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
