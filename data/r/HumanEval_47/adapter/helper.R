show_value <- function(value) {
  paste(deparse(value, control = "digits17"), collapse = " ")
}

check <- function(c, x, expected) {
  result <- median(x)
  ok <- is.numeric(result) && length(result) == 1L &&
    isTRUE(as.vector(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
