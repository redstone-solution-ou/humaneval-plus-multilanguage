#' Will the object fly?
#'
#' Determine whether the object `q` will fly. The object flies if it is
#' balanced (its elements form a palindrome) and the sum of its elements is
#' less than or equal to the maximum possible weight `w`.
#'
#' @param q A numeric vector, possibly empty.
#' @param w A single number, the maximum possible weight.
#' @return `TRUE` if the object will fly, `FALSE` otherwise.
#'
#' @examples
#' will_it_fly(c(1, 2), 5)
#' # FALSE: 1 + 2 is less than the maximum possible weight, but it's unbalanced.
#'
#' will_it_fly(c(3, 2, 3), 1)
#' # FALSE: it's balanced, but 3 + 2 + 3 is more than the maximum possible weight.
#'
#' will_it_fly(c(3, 2, 3), 9)
#' # TRUE: 3 + 2 + 3 is less than the maximum possible weight, and it's balanced.
#'
#' will_it_fly(c(3), 5)
#' # TRUE: 3 is less than the maximum possible weight, and it's balanced.
will_it_fly <- function(q, w) {
  all(q == rev(q)) && sum(q) <= w
}
