#' Mean absolute deviation around the mean
#'
#' For a given vector of input numbers, calculate the Mean Absolute Deviation
#' around the mean of this dataset.
#' Mean Absolute Deviation is the average absolute difference between each
#' element and a centerpoint (mean in this case):
#' MAD = average | x - x_mean |
#'
#' @param numbers A numeric (double) vector.
#' @return A single double, the mean absolute deviation of `numbers`.
#' @examples
#' mean_absolute_deviation(c(1.0, 2.0, 3.0, 4.0))
#' # 1
mean_absolute_deviation <- function(numbers) {
  mean(abs(numbers - mean(numbers)))
}
