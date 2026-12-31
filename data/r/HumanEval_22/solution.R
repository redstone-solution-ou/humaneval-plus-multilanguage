#' Filter a list of arbitrary R values, keeping only the integers
#'
#' An element is kept when it is a single value of type integer (such as `5L`).
#' Doubles (even whole ones such as `5`), logicals, strings, `NULL` and nested
#' lists are dropped.
#'
#' @param values A list of arbitrary R values.
#' @return An integer vector with the integers of `values`, in their original
#'   order (`integer(0)` if there are none).
#'
#' @examples
#' filter_integers(list("a", 3.14, 5L))
#' # [1] 5
#' filter_integers(list(1L, 2L, 3L, "abc", list(), list()))
#' # [1] 1 2 3
filter_integers <- function(values) {
  keep <- vapply(
    values,
    function(x) is.integer(x) && length(x) == 1L,
    logical(1)
  )
  as.integer(unlist(values[keep]))
}
