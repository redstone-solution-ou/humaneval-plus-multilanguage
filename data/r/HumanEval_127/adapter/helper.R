show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, interval1, interval2, expected) {
  result <- intersection(interval1, interval2)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
