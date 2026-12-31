#' Sum of magnitudes multiplied by the product of signs
#'
#' You are given a numeric vector `arr` of integers and you need to return
#' the sum of the magnitudes of the integers multiplied by the product of all
#' signs of each number in the vector, represented by 1, -1 or 0.
#' Note: return `NULL` for an empty `arr`.
#'
#' @param arr A numeric vector of whole numbers, possibly empty.
#' @return A single number, or `NULL` if `arr` is empty.
#'
#' @examples
#' prod_signs(c(1, 2, 2, -4))  # -9
#' prod_signs(c(0, 1))         # 0
#' prod_signs(numeric(0))      # NULL
prod_signs <- function(arr) {
  if (length(arr) == 0) {
    return(NULL)
  }
  sum(abs(arr)) * prod(sign(arr))
}
