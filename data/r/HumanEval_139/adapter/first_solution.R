#' Special (Brazilian) factorial
#'
#' The Brazilian factorial is defined as:
#'
#'   brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
#'
#' where n > 0.
#'
#' The function receives a whole number and returns the special factorial of
#' this number.
#'
#' @param n A single positive whole number.
#' @return A single number (double), the special factorial of `n`. The result
#'   must be exact when it is at most 2^53.
#'
#' @examples
#' special_factorial(4)
#' # [1] 288
special_factorial <- function(n) {
  # cumprod(1:n) holds the factorials 1!, 2!, ..., n!
  prod(cumprod(seq_len(n)))
}
