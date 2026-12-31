show_value <- function(x) {
  if (is.numeric(x) && length(x) == 1L) {
    format(x, digits = 17, scientific = FALSE)
  } else {
    paste(deparse(x), collapse = " ")
  }
}

check <- function(c, n, expected) {
  result <- starts_one_ends(n)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    as.vector(result) == expected
  if (!ok) {
    stop(sprintf(
      "case %d: starts_one_ends(%s) returned %s, expected %s",
      c, show_value(n), show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
