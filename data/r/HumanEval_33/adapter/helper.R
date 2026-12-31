same_numbers <- function(result, expected) {
  if (!is.numeric(result) || length(result) != length(expected)) {
    return(FALSE)
  }
  close <- is.finite(expected) &
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
  isTRUE(all(result == expected | close))
}

show_value <- function(x) {
  paste(deparse(x), collapse = "")
}

check <- function(c, l, expected) {
  result <- sort_third(l)
  if (!same_numbers(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
