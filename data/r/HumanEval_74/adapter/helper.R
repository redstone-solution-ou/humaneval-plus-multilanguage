show_value <- function(x) {
  paste(deparse(x), collapse = " ")
}

check <- function(c, lst1, lst2, expected) {
  result <- total_match(lst1, lst2)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
