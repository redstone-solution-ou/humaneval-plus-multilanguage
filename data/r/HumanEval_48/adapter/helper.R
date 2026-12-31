check <- function(c, text, expected) {
  result <- is_palindrome(text)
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
