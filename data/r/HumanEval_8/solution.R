#' Sum and product of a vector of integers
#'
#' For a given vector of whole numbers, return a numeric vector of length two
#' that holds the sum and the product of all its elements, in this order.
#' The empty sum is equal to 0 and the empty product is equal to 1.
#'
#' @param numbers A numeric vector of whole numbers, possibly empty.
#' @return An unnamed numeric vector of length 2: the sum, then the product.
#'
#' @examples
#' sum_product(numeric(0))
#' # [1] 0 1
#' sum_product(c(1, 2, 3, 4))
#' # [1] 10 24
sum_product <- function(numbers) {
  numbers <- as.numeric(numbers)
  c(sum(numbers), prod(numbers))
}
