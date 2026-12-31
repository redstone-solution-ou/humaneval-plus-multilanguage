show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, s, chars, expected) {
  result <- reverse_delete(s, chars)
  ok <- is.list(result) &&
    length(result) == 2L &&
    identical(result[[1]], expected[[1]]) &&
    identical(result[[2]], expected[[2]])
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
