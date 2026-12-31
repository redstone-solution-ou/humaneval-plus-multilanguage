#' Pluck the node with the smallest even value
#'
#' Given a numeric vector representing a branch of a tree that has
#' non-negative integer nodes, pluck one of the nodes and return it.
#' The plucked node should be the node with the smallest even value.
#' If multiple nodes with the same smallest even value are found, return
#' the node that has the smallest index.
#'
#' The plucked node should be returned as a numeric vector of length two,
#' `c(smallest_value, its_index)`. The index is zero-based: the first node
#' of the branch has index 0.
#' If there are no even values or the given vector is empty, return
#' `numeric(0)`.
#'
#' Constraints:
#' * `length(arr) <= 10000`
#' * every node value is a whole number `>= 0`
#'
#' @param arr A numeric vector of non-negative whole numbers, possibly empty.
#' @return A numeric vector `c(smallest_value, its_index)` with a zero-based
#'   index, or `numeric(0)` if there is no even value.
#'
#' @examples
#' # 2 is the smallest even value, and its zero-based index is 1.
#' pluck(c(4, 2, 3))
#' # [1] 2 1
#'
#' # 2 is the smallest even value, and its zero-based index is 1.
#' pluck(c(1, 2, 3))
#' # [1] 2 1
#'
#' pluck(numeric(0))
#' # numeric(0)
#'
#' # 0 is the smallest value, but there are two zeros, so we choose the
#' # first zero, which has the smallest index.
#' pluck(c(5, 0, 3, 0, 4, 2))
#' # [1] 0 1
pluck <- function(arr) {
  even <- which(arr %% 2 == 0)
  if (length(even) == 0) {
    return(numeric(0))
  }
  # which.min() returns the first position of the minimum
  i <- even[which.min(arr[even])]
  c(arr[i], i - 1)
}
