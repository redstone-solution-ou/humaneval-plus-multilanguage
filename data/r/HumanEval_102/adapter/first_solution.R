#' Largest even integer in a range
#'
#' Takes two positive whole numbers `x` and `y` and returns the biggest even
#' integer that is in the range [x, y], inclusive. If there is no such number,
#' returns -1.
#'
#' @param x A positive whole number, the lower bound of the range.
#' @param y A positive whole number, the upper bound of the range.
#' @return The biggest even integer in [x, y] as a single number, or -1 if
#'   there is none.
#'
#' @examples
#' choose_num(12, 15) # 14
#' choose_num(13, 12) # -1
choose_num <- function(x, y) {
  largest_even <- y - y %% 2
  if (largest_even >= x) largest_even else -1
}
