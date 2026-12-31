#' Return the larger of two values
#'
#' Create a function that takes two values, each one a number or a string
#' representing a real number, and returns the larger one in its given type
#' (the original number or the original string).
#' Return `NULL` if the values are equal.
#'
#' Note: if a real number is represented as a string, the decimal mark might
#' be `.` or `,`.
#'
#' @param a A single number or a single string representing a real number.
#' @param b A single number or a single string representing a real number.
#' @return The larger of `a` and `b`, unchanged, or `NULL` if they are equal.
#'
#' @examples
#' compare_one(1, 2.5)      # 2.5
#' compare_one(1, "2,3")    # "2,3"
#' compare_one("5,1", "6")  # "6"
#' compare_one("1", 1)      # NULL
compare_one <- function(a, b) {
  stop("not implemented")
}
