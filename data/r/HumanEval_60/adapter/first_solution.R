#' Sum the integers from 1 to n
#'
#' @param n A positive whole number.
#' @return The sum of the integers from 1 to `n`, as a double.
#'
#' @examples
#' sum_to_n(30)
#' # [1] 465
#' sum_to_n(100)
#' # [1] 5050
#' sum_to_n(5)
#' # [1] 15
#' sum_to_n(10)
#' # [1] 55
#' sum_to_n(1)
#' # [1] 1
sum_to_n <- function(n) {
  n <- as.numeric(n)
  n * (n + 1) / 2
}
