show_value <- function(x) {
  text <- paste(deparse(x), collapse = " ")
  if (nchar(text) > 400) {
    text <- paste0(substr(text, 1, 400), "...")
  }
  text
}

check <- function(c, n, expected) {
  result <- string_sequence(n)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
