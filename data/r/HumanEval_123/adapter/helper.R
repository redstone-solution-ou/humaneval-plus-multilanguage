show_value <- function(x) {
  if (is.numeric(x)) {
    paste0("c(", paste(format(x, digits = 16, trim = TRUE, scientific = FALSE), collapse = ", "), ")")
  } else {
    paste(deparse(x), collapse = " ")
  }
}

check <- function(c, n, expected) {
  result <- get_odd_collatz(n)
  ok <- is.numeric(result) &&
    length(result) == length(expected) &&
    !anyNA(result) &&
    all(result == expected)
  if (!ok) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)),
         call. = FALSE)
  }
  invisible(NULL)
}
