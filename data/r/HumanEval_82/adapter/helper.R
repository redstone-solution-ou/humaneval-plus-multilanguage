check <- function(c, string, expected) {
  result <- prime_length(string)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
