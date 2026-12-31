check <- function(c, number, expected) {
  result <- int_to_mini_roman(number)
  ok <- is.character(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", as.integer(c),
                 paste(deparse(result), collapse = " "),
                 paste(deparse(expected), collapse = " ")))
  }
  invisible(NULL)
}
