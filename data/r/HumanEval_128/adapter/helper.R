show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, arr, expected) {
  result <- prod_signs(arr)
  ok <- if (is.null(expected)) {
    is.null(result)
  } else {
    is.numeric(result) && length(result) == 1 && !is.na(result) &&
      result == expected
  }
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
