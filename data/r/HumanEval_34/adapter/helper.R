same_values <- function(result, expected, x) {
  if (length(result) != length(expected)) {
    return(FALSE)
  }
  if (length(expected) == 0L) {
    return(is.null(result) || is.atomic(result))
  }
  if (!is.atomic(result)) {
    return(FALSE)
  }
  if (is.character(expected)) {
    return(is.character(result) && isTRUE(all(result == expected)))
  }
  if (is.logical(x) != is.logical(result)) {
    return(FALSE)
  }
  if (!is.numeric(result) && !is.logical(result)) {
    return(FALSE)
  }
  # Whole numbers are compared exactly, other doubles with a tolerance.
  whole <- expected == round(expected)
  close <- abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
  isTRUE(all(ifelse(whole, result == expected, close)))
}

show_value <- function(value) {
  paste(deparse(value, control = c("keepNA", "keepInteger", "digits17")),
        collapse = " ")
}

check <- function(c, x, expected) {
  result <- sorted_unique(x)
  if (!same_values(result, expected, x)) {
    stop(sprintf("case %d: got %s, expected %s", as.integer(c),
                 show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
