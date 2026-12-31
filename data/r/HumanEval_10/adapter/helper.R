show_value <- function(x) paste(deparse(x), collapse = " ")

check <- function(c, string, expected) {
  result <- make_palindrome(string)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s", c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
