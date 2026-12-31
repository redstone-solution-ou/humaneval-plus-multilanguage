show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

same_value <- function(result, expected) {
  if (is.null(expected)) {
    return(is.null(result))
  }
  is.numeric(result) && length(result) == 1 && !is.na(result) &&
    result == expected
}

check <- function(c, lst, expected) {
  result <- next_smallest(lst)
  if (!same_value(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
}
