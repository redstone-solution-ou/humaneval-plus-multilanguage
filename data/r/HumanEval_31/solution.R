#' Test whether a number is prime
#'
#' @param n A whole number, stored as a double (it may exceed the range of an
#'   R integer, up to 2^53 in magnitude).
#' @return `TRUE` if `n` is prime, and `FALSE` otherwise.
#'
#' @examples
#' is_prime(6)
#' #> [1] FALSE
#' is_prime(101)
#' #> [1] TRUE
#' is_prime(11)
#' #> [1] TRUE
#' is_prime(13441)
#' #> [1] TRUE
#' is_prime(61)
#' #> [1] TRUE
#' is_prime(4)
#' #> [1] FALSE
#' is_prime(1)
#' #> [1] FALSE
is_prime <- function(n) {
  if (n < 2) {
    return(FALSE)
  }
  if (n < 4) {
    return(TRUE)
  }
  if (n %% 2 == 0) {
    return(FALSE)
  }
  d <- 3
  while (d * d <= n) {
    if (n %% d == 0) {
      return(FALSE)
    }
    d <- d + 2
  }
  TRUE
}
