show_value <- function(x) paste(deparse(x), collapse = " ")

check <- function(c, grades, expected) {
  result <- numerical_letter_grade(grades)
  if (!identical(result, expected)) {
    stop(sprintf("case %d: got %s, expected %s",
                 c, show_value(result), show_value(expected)))
  }
  invisible(NULL)
}
