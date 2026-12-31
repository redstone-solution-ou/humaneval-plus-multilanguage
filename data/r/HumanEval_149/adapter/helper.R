show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, lst, expected) {
  result <- sorted_list_sum(lst)
  if (!is.character(result) || !identical(unname(result), expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
