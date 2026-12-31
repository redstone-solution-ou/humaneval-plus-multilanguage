#' Convert GPAs to letter grades
#'
#' It is the last week of the semester and the teacher has to give the grades
#' to students. The teacher has been making her own algorithm for grading.
#' The only problem is, she has lost the code she used for grading.
#' She has given you a vector of GPAs for some students and you have to write
#' a function that returns a vector of letter grades using the following table:
#'
#'          GPA       |    Letter grade
#'           4.0                A+
#'         > 3.7                A
#'         > 3.3                A-
#'         > 3.0                B+
#'         > 2.7                B
#'         > 2.3                B-
#'         > 2.0                C+
#'         > 1.7                C
#'         > 1.3                C-
#'         > 1.0                D+
#'         > 0.7                D
#'         > 0.0                D-
#'           0.0                E
#'
#' @param grades A numeric vector of GPAs, possibly empty.
#' @return An unnamed character vector with the letter grade of each GPA, in
#'   the same order (`character(0)` if `grades` is empty).
#'
#' @examples
#' numerical_letter_grade(c(4.0, 3, 1.7, 2, 3.5))
#' # [1] "A+" "B"  "C-" "C"  "A-"
numerical_letter_grade <- function(grades) {
  breaks <- c(0.0, 0.7, 1.0, 1.3, 1.7, 2.0, 2.3, 2.7, 3.0, 3.3, 3.7)
  labels <- c("E", "D-", "D", "D+", "C-", "C", "C+", "B-", "B", "B+", "A-", "A")
  # left.open = TRUE counts the breaks that are strictly below each grade.
  result <- labels[findInterval(grades, breaks, left.open = TRUE) + 1L]
  result[grades == 4.0] <- "A+"
  result
}
