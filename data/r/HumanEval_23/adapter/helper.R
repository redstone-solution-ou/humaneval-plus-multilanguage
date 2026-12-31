check <- function(c, string, expected) {
  # The literals of this file are UTF-8, whatever the locale is.
  Encoding(string) <- "UTF-8"
  result <- strlen(string)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c,
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
