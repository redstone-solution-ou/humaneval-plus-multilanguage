#' Strange sort
#'
#' Given a numeric vector of integers, return its values in strange order.
#' Strange sorting is when you start with the minimum value, then take the
#' maximum of the remaining integers, then the minimum, and so on.
#'
#' @param lst A numeric vector of whole numbers (doubles), possibly empty.
#' @return A numeric vector with the values of `lst` in strange order;
#'   `numeric(0)` if `lst` is empty.
#'
#' @examples
#' strange_sort_list(c(1, 2, 3, 4))  # c(1, 4, 2, 3)
#' strange_sort_list(c(5, 5, 5, 5))  # c(5, 5, 5, 5)
#' strange_sort_list(numeric(0))     # numeric(0)
strange_sort_list <- function(lst) {
  n <- length(lst)
  ascending <- sort(lst)
  # Interleave the ascending and descending orders, then keep the first n.
  as.vector(rbind(ascending, rev(ascending)))[seq_len(n)]
}
