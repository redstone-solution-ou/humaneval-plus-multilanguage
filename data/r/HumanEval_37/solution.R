#' Sort the values at every other position of a vector
#'
#' Takes a numeric vector `x` and returns a vector of the same length that is
#' identical to `x` at the even positions (the second, fourth, ... elements),
#' while its values at the odd positions (the first, third, fifth, ...
#' elements) are the values of `x` at the odd positions, but sorted in
#' increasing order. Positions are counted from 1, as usual in R.
#'
#' @param x A numeric vector, possibly empty.
#' @return A numeric vector of the same length as `x`.
#'
#' @examples
#' sort_even(c(1, 2, 3))
#' # [1] 1 2 3
#' sort_even(c(5, 6, 3, 4))
#' # [1] 3 6 5 4
sort_even <- function(x) {
  odd <- seq_along(x) %% 2 == 1
  x[odd] <- sort(x[odd])
  x
}
