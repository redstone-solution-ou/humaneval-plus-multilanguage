#' Sum of the odd elements in even positions
#'
#' Given a non-empty numeric vector of integers, return the sum of all of the
#' odd elements that are in even positions. Positions are counted from zero, so
#' the even positions are those of the 1st, 3rd, 5th, ... elements of the
#' vector.
#'
#' @param lst A non-empty numeric vector of whole numbers.
#' @return A single number: the sum of the selected elements, or 0 if there
#'   are none.
#'
#' @examples
#' solution(c(5, 8, 7, 1))        # 12
#' solution(c(3, 3, 3, 3, 3))     # 9
#' solution(c(30, 13, 24, 321))   # 0
solution <- function(lst) {
  in_even_position <- seq_along(lst) %% 2 == 1
  is_odd <- lst %% 2 == 1
  sum(lst[in_even_position & is_odd])
}
