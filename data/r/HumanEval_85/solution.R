#' Sum the even elements at even positions
#'
#' Given a non-empty vector of integers `lst`, add the even elements that are
#' at even positions (the 2nd, 4th, 6th, ... elements, as R counts positions
#' from 1).
#'
#' @param lst A non-empty numeric vector of whole numbers.
#' @return A single number: the sum of the selected elements, or 0 if there
#'   are none.
#'
#' @examples
#' add(c(4, 2, 6, 7))  # 2
add <- function(lst) {
  sum(lst[seq_along(lst) %% 2 == 0 & lst %% 2 == 0])
}
