check <- function(c, grid, capacity, expected) {
  result <- max_fill(grid, capacity)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      as.integer(c),
      paste(deparse(result), collapse = " "),
      paste(deparse(expected), collapse = " ")
    ))
  }
  invisible(NULL)
}
