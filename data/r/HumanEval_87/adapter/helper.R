show_value <- function(value) {
  paste(deparse(value, width.cutoff = 500L), collapse = " ")
}

same_coordinate <- function(actual, expected) {
  is.numeric(actual) &&
    length(actual) == length(expected) &&
    !anyNA(actual) &&
    all(actual == expected)
}

same_coordinates <- function(actual, expected) {
  if (!is.list(actual) || length(actual) != length(expected)) {
    return(FALSE)
  }
  for (i in seq_along(expected)) {
    if (!same_coordinate(actual[[i]], expected[[i]])) {
      return(FALSE)
    }
  }
  TRUE
}

check <- function(c, lst, x, expected) {
  actual <- get_row(lst, x)
  if (!same_coordinates(actual, expected)) {
    stop(sprintf("case %d: got %s, expected %s", as.integer(c),
                 show_value(actual), show_value(expected)), call. = FALSE)
  }
  invisible(NULL)
}
