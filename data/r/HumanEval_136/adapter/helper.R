same_value <- function(actual, expected) {
  if (is.null(expected)) {
    return(is.null(actual))
  }
  is.numeric(actual) && length(actual) == 1 && !is.na(actual) &&
    actual == expected
}

show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, numbers, expected) {
  result <- largest_smallest_integers(numbers)
  ok <- is.list(result) && length(result) == 2 &&
    same_value(result[[1]], expected[[1]]) &&
    same_value(result[[2]], expected[[2]])
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
