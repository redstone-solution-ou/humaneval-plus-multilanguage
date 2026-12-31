#' Count the bucket drops needed to empty a grid of wells
#'
#' You are given a rectangular grid of wells. Each row represents a single
#' well, and each 1 in a row represents a single unit of water.
#' Each well has a corresponding bucket that can be used to extract water
#' from it, and all buckets have the same capacity.
#' Your task is to use the buckets to empty the wells.
#' Return the number of times you need to lower the buckets.
#'
#' Constraints:
#' * all wells have the same length
#' * 1 <= nrow(grid) <= 10^2
#' * 1 <= ncol(grid) <= 10^2
#' * grid[i, j] is 0 or 1
#' * 1 <= capacity <= 10
#'
#' @param grid An integer matrix of 0s and 1s, with one row per well.
#' @param capacity The capacity of each bucket, a single integer.
#' @return The number of times the buckets are lowered, a single whole number.
#'
#' @examples
#' grid <- rbind(c(0L, 0L, 1L, 0L), c(0L, 1L, 0L, 0L), c(1L, 1L, 1L, 1L))
#' max_fill(grid, 1L)  # 6
#'
#' grid <- rbind(
#'   c(0L, 0L, 1L, 1L),
#'   c(0L, 0L, 0L, 0L),
#'   c(1L, 1L, 1L, 1L),
#'   c(0L, 1L, 1L, 1L)
#' )
#' max_fill(grid, 2L)  # 5
#'
#' grid <- rbind(c(0L, 0L, 0L), c(0L, 0L, 0L))
#' max_fill(grid, 5L)  # 0
max_fill <- function(grid, capacity) {
  sum(ceiling(rowSums(grid) / capacity))
}
