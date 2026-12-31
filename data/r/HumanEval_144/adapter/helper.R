show_value <- function(v) {
  paste(deparse(v), collapse = " ")
}

check <- function(c, x, n, expected) {
  result <- simplify(x, n)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
