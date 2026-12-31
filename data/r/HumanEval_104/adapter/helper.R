show_value <- function(value) {
  paste(deparse(value, width.cutoff = 500L), collapse = " ")
}

check <- function(c, x, expected) {
  result <- unique_digits(x)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(result == expected))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
