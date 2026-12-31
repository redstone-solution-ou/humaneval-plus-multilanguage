show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, l1, l2, expected) {
  result <- common(l1, l2)
  if (!is.numeric(result) || !identical(as.numeric(result), as.numeric(expected))) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
