#' Sorted unique elements of a vector
#'
#' Returns the distinct elements of `x` in increasing order. Strings are
#' ordered by code point (as in the C locale), whatever the current locale.
#'
#' @param x An atomic vector (numeric, character or logical) without missing
#'   values.
#' @return A vector of the same type as `x` that holds each distinct element
#'   of `x` once, sorted in increasing order.
#' @examples
#' sorted_unique(c(5, 3, 5, 2, 3, 3, 9, 0, 123))
#' # [1]   0   2   3   5   9 123
sorted_unique <- function(x) {
  # The radix method always sorts strings in the C locale.
  sort(unique(x), method = "radix")
}
