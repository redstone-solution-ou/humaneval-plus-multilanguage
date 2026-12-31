show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, l, expected) {
  result <- triples_sum_to_zero(l)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
