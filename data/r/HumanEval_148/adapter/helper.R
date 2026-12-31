show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

check <- function(c, planet1, planet2, expected) {
  result <- bf(planet1, planet2)
  ok <- is.character(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(result == expected)
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
}
