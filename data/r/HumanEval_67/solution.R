#' Count the mangoes in a basket of fruit
#'
#' A basket contains apples, oranges and mangoes. Given a string that
#' states the number of apples and oranges, and the total number of fruits
#' in the basket, return the number of mangoes in the basket.
#'
#' @param s A string of the form "<a> apples and <b> oranges", where
#'   <a> and <b> are non-negative whole numbers.
#' @param n The total number of fruits in the basket (a whole number).
#' @return The number of mangoes in the basket (a whole number).
#'
#' @examples
#' fruit_distribution("5 apples and 6 oranges", 19)    # 19 - 5 - 6 = 8
#' fruit_distribution("0 apples and 1 oranges", 3)     # 3 - 0 - 1 = 2
#' fruit_distribution("2 apples and 3 oranges", 100)   # 100 - 2 - 3 = 95
#' fruit_distribution("100 apples and 1 oranges", 120) # 120 - 100 - 1 = 19
fruit_distribution <- function(s, n) {
  counts <- regmatches(s, gregexpr("[0-9]+", s))[[1]]
  n - sum(as.numeric(counts))
}
