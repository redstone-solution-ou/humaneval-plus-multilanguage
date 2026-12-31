#' Check whether a vector is sorted in ascending order
#'
#' Given a numeric vector, return whether or not its elements are sorted in
#' ascending order. If the vector has more than 1 duplicate of the same
#' number, return FALSE. Assume no negative numbers and only whole numbers.
#'
#' @param x A numeric vector of non-negative whole numbers, possibly empty.
#' @return A single logical value, TRUE or FALSE.
#'
#' @examples
#' is_sorted(c(5))                    # TRUE
#' is_sorted(c(1, 2, 3, 4, 5))        # TRUE
#' is_sorted(c(1, 3, 2, 4, 5))        # FALSE
#' is_sorted(c(1, 2, 3, 4, 5, 6))     # TRUE
#' is_sorted(c(1, 2, 3, 4, 5, 6, 7))  # TRUE
#' is_sorted(c(1, 3, 2, 4, 5, 6, 7))  # FALSE
#' is_sorted(c(1, 2, 2, 3, 3, 4))     # TRUE
#' is_sorted(c(1, 2, 2, 2, 3, 4))     # FALSE
is_sorted <- function(x) {
  # In a sorted vector, three equal values are always adjacent, so a value
  # that occurs more than twice gives a zero difference at lag 2.
  !is.unsorted(x) && !any(diff(x, lag = 2) == 0)
}
