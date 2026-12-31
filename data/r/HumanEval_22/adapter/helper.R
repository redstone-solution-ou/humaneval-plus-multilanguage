show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, values, expected) {
  result <- filter_integers(values)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
