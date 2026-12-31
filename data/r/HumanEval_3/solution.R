#' Detect whether a bank account balance falls below zero
#'
#' You're given a vector of deposit and withdrawal operations on a bank account
#' that starts with zero balance. Your task is to detect if at any point the
#' balance of the account falls below zero, and in that case the function should
#' return TRUE. Otherwise it should return FALSE.
#'
#' @param operations A numeric vector of whole numbers (possibly empty):
#'   positive values are deposits, negative values are withdrawals.
#' @return A single logical value: TRUE if the balance ever falls below zero,
#'   FALSE otherwise.
#'
#' @examples
#' below_zero(c(1, 2, 3))
#' # FALSE
#' below_zero(c(1, 2, -4, 5))
#' # TRUE
below_zero <- function(operations) {
  any(cumsum(operations) < 0)
}
