show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, s, expected) {
  result <- words_string(s)
  if (!is.character(result) || !identical(as.character(result), expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
