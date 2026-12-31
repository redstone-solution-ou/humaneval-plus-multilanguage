#' Modular power of two
#'
#' Return 2^n modulo p (be aware of numerics: 2^n itself can be far too large
#' to be represented exactly by a double).
#'
#' @param n A non-negative whole number (a numeric scalar).
#' @param p A positive whole number (a numeric scalar), at most 2^26.
#' @return A numeric scalar: the remainder of 2^n divided by p.
#'
#' @examples
#' modp(3, 5)       # 3
#' modp(1101, 101)  # 2
#' modp(0, 101)     # 1
#' modp(3, 11)      # 8
#' modp(100, 101)   # 1
modp <- function(n, p) {
  # Work with doubles: products of two residues stay below 2^53.
  n <- as.numeric(n)
  p <- as.numeric(p)
  result <- 1 %% p
  base <- 2 %% p
  while (n > 0) {
    if (n %% 2 == 1) {
      result <- (result * base) %% p
    }
    base <- (base * base) %% p
    n <- n %/% 2
  }
  result
}
