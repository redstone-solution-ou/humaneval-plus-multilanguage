show_value <- function(value) {
  paste(deparse(value, control = "digits17"), collapse = " ")
}

check <- function(c, lst, expected) {
  result <- sum_squares(lst)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
