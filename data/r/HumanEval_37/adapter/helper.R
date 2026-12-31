show_value <- function(v) {
  paste(deparse(v, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

same_floats <- function(result, expected) {
  is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(abs(as.vector(result) - expected) <= 1e-06 + 1e-7 * abs(expected)))
}

check <- function(c, x, expected) {
  result <- sort_even(x)
  if (!same_floats(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
