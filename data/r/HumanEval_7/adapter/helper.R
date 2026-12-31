show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, strings, substring, expected) {
  result <- filter_by_substring(strings, substring)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
