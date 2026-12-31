show_value <- function(x) {
  text <- paste(deparse(x), collapse = " ")
  if (nchar(text) > 300) {
    text <- paste0(substr(text, 1, 300), "...")
  }
  text
}

check <- function(c, string, expected) {
  result <- all_prefixes(string)
  if (!identical(result, expected)) {
    stop(sprintf(
      "case %d: got %s, expected %s",
      c, show_value(result), show_value(expected)
    ))
  }
  invisible(NULL)
}
