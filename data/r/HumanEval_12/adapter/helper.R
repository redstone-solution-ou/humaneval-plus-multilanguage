check <- function(c, strings, expected) {
  result <- longest(strings)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ), call. = FALSE)
  }
  invisible(NULL)
}
