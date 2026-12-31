check <- function(c, n, expected) {
  result <- even_odd_palindrome(n)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(result == expected)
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
