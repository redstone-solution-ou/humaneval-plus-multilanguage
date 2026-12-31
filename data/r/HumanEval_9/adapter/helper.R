show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, numbers, expected) {
  result <- rolling_max(numbers)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(result == expected))
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)),
         call. = FALSE)
  }
  invisible(NULL)
}
