show_value <- function(x) paste(deparse(x), collapse = " ")

check <- function(c, strings, prefix, expected) {
  result <- filter_by_prefix(strings, prefix)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
