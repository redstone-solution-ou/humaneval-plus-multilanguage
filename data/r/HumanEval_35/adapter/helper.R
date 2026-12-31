show_value <- function(value) {
  paste(deparse(value, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, x, expected) {
  result <- max_element(x)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    (result == expected ||
      isTRUE(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
