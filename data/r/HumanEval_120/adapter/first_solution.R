#' Maximum k numbers of a vector
#'
#' Given a numeric vector `arr` of whole numbers and a non-negative whole
#' number `k`, return a vector of length `k` with the `k` largest numbers of
#' `arr`, sorted in increasing order.
#'
#' Notes:
#' 1. The length of `arr` is in the range 1 to 1000.
#' 2. The elements of `arr` are in the range -1000 to 1000.
#' 3. `0 <= k <= length(arr)`. When `k` is 0, the result is `numeric(0)`.
#'
#' @param arr A numeric vector of whole numbers.
#' @param k The number of elements to return.
#' @return A numeric vector of length `k`, sorted in increasing order.
#'
#' @examples
#' maximum(c(-3, -4, 5), 3)
#' # [1] -4 -3  5
#' maximum(c(4, -4, 4), 2)
#' # [1] 4 4
#' maximum(c(-3, 2, 1, 2, -1, -2, 1), 1)
#' # [1] 2
maximum <- function(arr, k) {
  sort(arr, decreasing = TRUE)[seq_len(k)] |> rev()
}
