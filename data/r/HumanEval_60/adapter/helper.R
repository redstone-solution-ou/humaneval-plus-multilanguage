show_value <- function(x) {
  if (is.numeric(x) && length(x) == 1L) {
    format(x, digits = 17, scientific = FALSE)
  } else {
    paste(deparse(x), collapse = " ")
  }
}

check <- function(c, n, expected) {
  result <- sum_to_n(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    as.numeric(result) == expected
  if (!ok) {
    stop(sprintf("case %d: sum_to_n(%s) returned %s, expected %s",
                 as.integer(c), show_value(n), show_value(result),
                 show_value(expected)))
  }
  invisible(NULL)
}
