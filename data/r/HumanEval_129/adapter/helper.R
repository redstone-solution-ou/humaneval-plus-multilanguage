format_vector <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, grid, k, expected) {
  result <- min_path(grid, k)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(as.vector(result) == expected)
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, format_vector(result), format_vector(expected)))
  }
  invisible(NULL)
}
