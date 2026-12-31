show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, paren_string, expected) {
  result <- separate_paren_groups(paren_string)
  ok <- is.character(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(result == expected)
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
