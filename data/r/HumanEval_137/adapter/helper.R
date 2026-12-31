same_value <- function(result, expected) {
  if (is.null(expected)) {
    return(is.null(result))
  }
  if (is.character(expected)) {
    return(identical(result, expected))
  }
  if (!is.numeric(result) || length(result) != 1L) {
    return(FALSE)
  }
  if (identical(as.numeric(result), expected)) {
    return(TRUE)
  }
  is.finite(result) && is.finite(expected) &&
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

check <- function(c, a, b, expected) {
  result <- compare_one(a, b)
  if (!same_value(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
