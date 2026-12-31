show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

same_value <- function(result, expected) {
  if (length(result) != 1L || !is.atomic(result) || is.na(result)) {
    return(FALSE)
  }
  if (is.character(expected)) {
    is.character(result) && result == expected
  } else {
    is.numeric(result) && result == expected
  }
}

check <- function(c, n, m, expected) {
  result <- rounded_avg(n, m)
  if (!same_value(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
