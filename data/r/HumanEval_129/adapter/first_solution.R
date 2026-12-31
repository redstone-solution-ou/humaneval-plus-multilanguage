#' Minimum path of length k in a grid
#'
#' Given a square numeric matrix `grid` with N rows and N columns (N >= 2) and
#' a positive integer `k`, each cell of the grid contains a value. Every
#' integer in the range [1, N * N] inclusive appears exactly once on the cells
#' of the grid.
#'
#' You have to find the minimum path of length k in the grid. You can start
#' from any cell, and in each step you can move to any of the neighbor cells,
#' in other words, you can go to cells which share an edge with your current
#' cell.
#' Please note that a path of length k means visiting exactly k cells (not
#' necessarily distinct).
#' You CANNOT go off the grid.
#' A path A (of length k) is considered less than a path B (of length k) if
#' after making the ordered vectors of the values on the cells that A and B go
#' through (let's call them vec_A and vec_B), vec_A is lexicographically less
#' than vec_B, in other words, there exists an integer index i (1 <= i <= k)
#' such that vec_A[i] < vec_B[i] and for any j (1 <= j < i) we have
#' vec_A[j] == vec_B[j].
#' It is guaranteed that the answer is unique.
#'
#' @param grid A square numeric matrix that holds each of the values 1 to N * N
#'   exactly once.
#' @param k The length of the path, a positive whole number.
#' @return A numeric vector of length k: the ordered values on the cells that
#'   the minimum path goes through.
#'
#' @examples
#' min_path(rbind(c(1, 2, 3), c(4, 5, 6), c(7, 8, 9)), 3)  # c(1, 2, 1)
#' min_path(rbind(c(5, 9, 3), c(4, 1, 6), c(7, 8, 2)), 1)  # 1
min_path <- function(grid, k) {
  # The best path starts at 1 and alternates with the smallest neighbor of 1.
  pos <- which(grid == 1, arr.ind = TRUE)
  distance <- abs(row(grid) - pos[1]) + abs(col(grid) - pos[2])
  smallest_neighbor <- min(grid[distance == 1])
  rep_len(c(1, smallest_neighbor), k)
}
