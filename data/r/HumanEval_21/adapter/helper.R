show_value <- function(x) {
  paste(deparse(x, control = c("keepNA", "keepInteger", "digits17")), collapse = " ")
}

floats_match <- function(result, expected) {
  if (!is.numeric(result) || length(result) != length(expected)) {
    return(FALSE)
  }
  result <- as.vector(result)
  close <- result == expected |
    abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
  isTRUE(all(close))
}

check <- function(c, numbers, expected) {
  result <- rescale_to_unit(numbers)
  if (!floats_match(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
