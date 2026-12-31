show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, lst, expected) {
  result <- skjkasdkd(lst)
  ok <- is.numeric(result) && length(result) == 1L && !is.na(result) &&
    result == expected
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", as.integer(c),
                 show_value(result), show_value(expected)), call. = FALSE)
  }
  invisible(NULL)
}
