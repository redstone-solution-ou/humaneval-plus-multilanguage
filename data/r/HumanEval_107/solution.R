is_palindrome <- function(x) {
  digits <- utf8ToInt(sprintf("%.0f", x))
  all(digits == rev(digits))
}

#' Count even and odd integer palindromes
#'
#' Given a positive integer `n`, return the number of even and the number of
#' odd integer palindromes that fall within the range 1 to `n`, inclusive.
#'
#' @param n A positive whole number, with 1 <= n <= 10^3.
#' @return An unnamed numeric vector of length 2: the number of even
#'   palindromes, then the number of odd palindromes.
#'
#' @examples
#' even_odd_palindrome(3)
#' # [1] 1 2
#' # The integer palindromes are 1, 2, 3. One of them is even, and two of
#' # them are odd.
#'
#' even_odd_palindrome(12)
#' # [1] 4 6
#' # The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them
#' # are even, and six of them are odd.
even_odd_palindrome <- function(n) {
  values <- as.numeric(seq_len(n))
  palindromes <- values[vapply(values, is_palindrome, logical(1))]
  c(sum(palindromes %% 2 == 0), sum(palindromes %% 2 == 1))
}
