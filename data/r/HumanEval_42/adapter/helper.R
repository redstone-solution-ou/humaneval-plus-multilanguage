show_value <- function(v) {
  paste(deparse(v, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

same_numbers <- function(result, expected) {
  if (!is.numeric(result) || length(result) != length(expected)) {
    return(FALSE)
  }
  if (length(expected) == 0) {
    return(TRUE)
  }
  if (anyNA(result)) {
    return(FALSE)
  }
  result <- as.vector(result)
  # Whole numbers are compared exactly, other lists with a tolerance.
  if (all(expected == round(expected))) {
    return(all(result == expected))
  }
  all(abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))
}

check <- function(c, x, expected) {
  result <- incr_list(x)
  if (!same_numbers(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
