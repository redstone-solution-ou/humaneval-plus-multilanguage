check <- function(c, decimal, expected) {
  result <- decimal_to_binary(decimal)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
