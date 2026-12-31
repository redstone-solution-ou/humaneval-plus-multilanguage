show_value <- function(x) paste(deparse(x), collapse = " ")

check <- function(c, words, expected) {
  result <- find_max(words)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
