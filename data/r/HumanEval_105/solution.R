#' Names of the digits in descending order
#'
#' Given a numeric vector of whole numbers, sort the numbers that are between
#' 1 and 9 inclusive, reverse the resulting vector, and then replace each digit
#' by its corresponding name from "One", "Two", "Three", "Four", "Five", "Six",
#' "Seven", "Eight", "Nine".
#'
#' If the vector is empty, the result is an empty character vector. Any number
#' outside the range 1 to 9 is ignored.
#'
#' @param arr A numeric vector of whole numbers, possibly empty.
#' @return An unnamed character vector with the names of the digits, from the
#'   largest digit to the smallest; `character(0)` if there are none.
#'
#' @examples
#' by_length(c(2, 1, 1, 4, 5, 8, 2, 3))
#' # sorted:   1 1 2 2 3 4 5 8
#' # reversed: 8 5 4 3 2 2 1 1
#' # result:   c("Eight", "Five", "Four", "Three", "Two", "Two", "One", "One")
#'
#' by_length(numeric(0))
#' # result:   character(0)
#'
#' by_length(c(1, -1, 55))
#' # -1 and 55 are ignored
#' # result:   "One"
by_length <- function(arr) {
  digit_names <- c(
    "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"
  )
  digits <- sort(arr[arr %in% 1:9], decreasing = TRUE)
  digit_names[digits]
}
