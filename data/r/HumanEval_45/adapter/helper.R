same_number <- function(result, expected) {
  if (!is.numeric(result) || length(result) != 1L) {
    return(FALSE)
  }
  result <- as.double(result)
  if (is.nan(expected)) {
    return(is.nan(result))
  }
  if (is.na(result)) {
    return(FALSE)
  }
  if (is.infinite(expected) || is.infinite(result)) {
    return(result == expected)
  }
  abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

show_value <- function(x) {
  if (is.numeric(x) && length(x) == 1L) {
    return(format(x, digits = 17))
  }
  paste(deparse(x), collapse = " ")
}

check <- function(c, a, h, expected) {
  result <- triangle_area(a, h)
  if (!same_number(result, expected)) {
    stop(sprintf(
      "case %d: triangle_area(%s, %s) returned %s, expected %s",
      as.integer(c), show_value(a), show_value(h),
      show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
