same_float <- function(x, y) {
  if (is.na(x) || is.na(y)) {
    return(is.nan(x) && is.nan(y))
  }
  if (x == y) {
    return(TRUE)
  }
  is.finite(x) && is.finite(y) && abs(x - y) <= 1e-06 + 1e-7 * abs(y)
}

same_floats <- function(result, expected) {
  if (!is.numeric(result) || length(result) != length(expected)) {
    return(FALSE)
  }
  for (i in seq_along(expected)) {
    if (!same_float(result[[i]], expected[[i]])) {
      return(FALSE)
    }
  }
  TRUE
}

show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, numbers, expected) {
  result <- find_closest_elements(numbers)
  if (!same_floats(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
