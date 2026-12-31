show_value <- function(x) {
  paste(deparse(x, control = "digits17"), collapse = " ")
}

check <- function(c, a, b, expected) {
  result <- greatest_common_divisor(a, b)
  ok <- is.numeric(result) && length(result) == 1L &&
    !is.na(result) && result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
