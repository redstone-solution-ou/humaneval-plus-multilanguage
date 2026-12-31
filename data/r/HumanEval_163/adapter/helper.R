show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, a, b, expected) {
  result <- generate_integers(a, b)
  if (!is.numeric(result) || !identical(as.numeric(result), expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
