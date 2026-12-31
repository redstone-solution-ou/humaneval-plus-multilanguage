same_counts <- function(result, expected) {
  if (!is.numeric(result) || length(result) != length(expected)) {
    return(FALSE)
  }
  if (length(expected) == 0L) {
    return(TRUE)
  }
  keys <- names(result)
  if (is.null(keys) || anyDuplicated(keys) > 0L) {
    return(FALSE)
  }
  index <- match(names(expected), keys)
  if (anyNA(index)) {
    return(FALSE)
  }
  isTRUE(all(as.vector(result)[index] == as.vector(expected)))
}

show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, test, expected) {
  result <- histogram(test)
  if (!same_counts(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
