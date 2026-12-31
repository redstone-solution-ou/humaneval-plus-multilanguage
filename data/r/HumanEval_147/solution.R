#' Count the triples whose sum is a multiple of 3
#'
#' You are given a positive integer `n`. Create an integer vector `a` of
#' length `n` where, for each `i` (1 <= i <= n), `a[i] = i * i - i + 1`.
#' Return the number of triples `(a[i], a[j], a[k])` of `a` where
#' `i < j < k` and `a[i] + a[j] + a[k]` is a multiple of 3.
#'
#' @param n A positive whole number, the length of `a`.
#' @return The number of valid triples, as a single number.
#'
#' @examples
#' get_max_triples(5)  # 1
#' # a is c(1, 3, 7, 13, 21)
#' # The only valid triple is (1, 7, 13).
get_max_triples <- function(n) {
  # a[i] %% 3 is 0 when i %% 3 == 2, and 1 otherwise, so a valid triple
  # has three elements with the same remainder.
  zeros <- (n + 1) %/% 3
  ones <- n - zeros
  choose(zeros, 3) + choose(ones, 3)
}
