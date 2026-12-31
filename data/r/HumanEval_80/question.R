#' Check whether a string is happy
#'
#' A string is happy if its length is at least 3 and every 3 consecutive
#' letters are distinct.
#'
#' @param s A character string (a character vector of length 1).
#' @return `TRUE` if the string is happy, `FALSE` otherwise.
#'
#' @examples
#' is_happy("a")     # FALSE
#' is_happy("aa")    # FALSE
#' is_happy("abcd")  # TRUE
#' is_happy("aabb")  # FALSE
#' is_happy("adb")   # TRUE
#' is_happy("xyy")   # FALSE
is_happy <- function(s) {
  stop("not implemented")
}
