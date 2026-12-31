#' Make a pile of stones
#'
#' Given a positive integer `n`, make a pile of `n` levels of stones.
#' The first level has `n` stones. The number of stones in the next level is:
#'   - the next odd number if `n` is odd.
#'   - the next even number if `n` is even.
#'
#' @param n A positive whole number (numeric scalar).
#' @return A numeric vector of length `n`, where the element at index `i`
#'   is the number of stones in level `i`.
#'
#' @examples
#' make_a_pile(3)
#' # [1] 3 5 7
make_a_pile <- function(n) {
  n + 2 * (seq_len(n) - 1)
}
