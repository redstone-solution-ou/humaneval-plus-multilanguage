#' Eat carrots to complete the day's meals
#'
#' You're a hungry rabbit, and you have already eaten a certain number of
#' carrots, but now you need to eat more carrots to complete the day's meals.
#' Return a numeric vector of two elements: the total number of carrots eaten
#' after your meals, and the number of carrots left after your meals.
#' If there are not enough remaining carrots, you will eat all the remaining
#' carrots, but will still be hungry.
#'
#' Constraints:
#' * 0 <= number <= 1000
#' * 0 <= need <= 1000
#' * 0 <= remaining <= 1000
#'
#' @param number The number of carrots that you have eaten (a whole number).
#' @param need The number of carrots that you need to eat (a whole number).
#' @param remaining The number of remaining carrots that exist in stock
#'   (a whole number).
#' @return An unnamed numeric vector of length 2: the total number of eaten
#'   carrots, then the number of carrots left.
#'
#' @examples
#' eat(5, 6, 10)   # c(11, 4)
#' eat(4, 8, 9)    # c(12, 1)
#' eat(1, 10, 10)  # c(11, 0)
#' eat(2, 11, 5)   # c(7, 0)
eat <- function(number, need, remaining) {
  eaten <- min(need, remaining)
  c(number + eaten, remaining - eaten)
}
