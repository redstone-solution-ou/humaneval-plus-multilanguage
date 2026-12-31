#' Check whether right shifts can sort a vector
#'
#' We have a numeric vector `arr` of N integers `arr[1], arr[2], ..., arr[N]`,
#' in random order. Determine whether it is possible to get a vector sorted in
#' non-decreasing order by performing the following operation on `arr`:
#' you are allowed to perform the right shift operation any number of times.
#'
#' One right shift operation means shifting all elements of the vector by one
#' position to the right. The last element of the vector is moved to the
#' starting position, i.e. index 1.
#'
#' Note: the given vector is guaranteed to have unique elements.
#'
#' @param arr A numeric vector of integer values, possibly empty.
#' @return `TRUE` if the sorted vector can be obtained by performing the above
#'   operation, `FALSE` otherwise. If the given vector is empty, `TRUE`.
#'
#' @examples
#' move_one_ball(c(3, 4, 5, 1, 2))  # TRUE
#' # Explanation: by performing 2 right shift operations, non-decreasing order
#' # can be achieved for the given vector.
#'
#' move_one_ball(c(3, 5, 4, 1, 2))  # FALSE
#' # Explanation: it is not possible to get non-decreasing order for the given
#' # vector by performing any number of right shift operations.
move_one_ball <- function(arr) {
  if (length(arr) == 0) {
    return(TRUE)
  }
  # A rotation of a sorted vector has at most one descent, seen as a circle.
  following <- c(arr[-1], arr[1])
  sum(arr > following) <= 1
}
