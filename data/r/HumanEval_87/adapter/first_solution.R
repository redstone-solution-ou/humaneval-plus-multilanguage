#' Find the coordinates of a value in ragged rows
#'
#' You are given two-dimensional data as a list of numeric vectors, one vector
#' per row. This is similar to a matrix but, unlike in a matrix, each row may
#' contain a different number of columns.
#'
#' Find every occurrence of `x` in `lst` and return a list of coordinates,
#' `list(c(row1, column1), c(row2, column2), ...)`. Rows and columns are
#' counted starting with 0 (not with 1, as R indices are).
#'
#' Sort the coordinates by row in ascending order, and the coordinates of the
#' same row by column in descending order.
#'
#' @param lst A list of numeric vectors, the rows. It may be empty, and a row
#'   may be empty (`numeric(0)`).
#' @param x A single integer-valued number, the value to find.
#' @return A list of numeric vectors of length 2, `c(row, column)`, or an empty
#'   list, `list()`, if `x` does not occur.
#'
#' @examples
#' get_row(list(
#'   c(1, 2, 3, 4, 5, 6),
#'   c(1, 2, 3, 4, 1, 6),
#'   c(1, 2, 3, 4, 5, 1)
#' ), 1)
#' # list(c(0, 0), c(1, 4), c(1, 0), c(2, 5), c(2, 0))
#'
#' get_row(list(), 1)
#' # list()
#'
#' get_row(list(numeric(0), c(1), c(1, 2, 3)), 3)
#' # list(c(2, 2))
get_row <- function(lst, x) {
  coords <- list()
  for (i in seq_along(lst)) {
    for (j in rev(which(lst[[i]] == x))) {
      coords[[length(coords) + 1]] <- c(i - 1, j - 1)
    }
  }
  coords
}
