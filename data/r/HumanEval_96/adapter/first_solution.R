#' Primes below a number
#'
#' Takes a non-negative integer and returns a vector of the prime numbers
#' that are strictly less than `n`, in increasing order.
#'
#' @param n A non-negative whole number.
#' @return A numeric vector of the primes less than `n`, or an empty numeric
#'   vector (`numeric(0)`) if there are none.
#'
#' @examples
#' count_up_to(5)   # c(2, 3)
#' count_up_to(11)  # c(2, 3, 5, 7)
#' count_up_to(0)   # numeric(0)
#' count_up_to(20)  # c(2, 3, 5, 7, 11, 13, 17, 19)
#' count_up_to(1)   # numeric(0)
#' count_up_to(18)  # c(2, 3, 5, 7, 11, 13, 17)
count_up_to <- function(n) {
  if (n <= 2) {
    return(numeric(0))
  }
  limit <- n - 1
  is_prime <- rep(TRUE, limit)
  is_prime[1] <- FALSE
  i <- 2
  while (i * i <= limit) {
    if (is_prime[i]) {
      is_prime[seq(i * i, limit, by = i)] <- FALSE
    }
    i <- i + 1
  }
  as.numeric(which(is_prime))
}
