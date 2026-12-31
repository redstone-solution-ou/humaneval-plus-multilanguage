#' Intersperse a delimiter between the elements of a vector
#'
#' Insert the number `delimiter` between every two consecutive elements of
#' the numeric vector `numbers`.
#'
#' @param numbers A numeric vector of whole numbers, possibly empty.
#' @param delimiter A single whole number.
#' @return A numeric vector with `delimiter` between consecutive elements of
#'   `numbers`, or `numeric(0)` if `numbers` is empty.
#'
#' @examples
#' intersperse(numeric(0), 4)
#' # numeric(0)
#' intersperse(c(1, 2, 3), 4)
#' # [1] 1 4 2 4 3
intersperse <- function(numbers, delimiter) {
  n <- length(numbers)
  if (n == 0) {
    return(numeric(0))
  }
  result <- rep(delimiter, 2 * n - 1)
  result[seq(1, by = 2, length.out = n)] <- numbers
  result
}
