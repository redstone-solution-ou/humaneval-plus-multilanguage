show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, s, n, expected) {
  result <- select_words(s, n)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
