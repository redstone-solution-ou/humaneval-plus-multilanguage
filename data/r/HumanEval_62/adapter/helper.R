show_value <- function(x) {
  paste(deparse(x, width.cutoff = 500L), collapse = " ")
}

same_floats <- function(result, expected) {
  is.numeric(result) &&
    length(result) == length(expected) &&
    isTRUE(all(abs(as.vector(result) - expected) <= 1e-06 + 1e-7 * abs(expected)))
}

check <- function(c, xs, expected) {
  result <- derivative(xs)
  if (!same_floats(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 as.integer(c), show_value(result), show_value(expected)),
         call. = FALSE)
  }
  invisible(NULL)
}
