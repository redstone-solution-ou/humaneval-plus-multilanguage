show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, a, b, expected) {
  result <- multiply(a, b)
  ok <- is.numeric(result) && length(result) == 1L &&
    !is.na(result) && result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
