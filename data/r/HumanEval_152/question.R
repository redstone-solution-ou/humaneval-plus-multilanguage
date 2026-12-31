#' Compare match scores with guesses
#'
#' I think we all remember that feeling when the result of some long-awaited
#' event is finally known. The feelings and thoughts you have at that moment
#' are definitely worth noting down and comparing.
#'
#' Your task is to determine if a person correctly guessed the results of a
#' number of matches. You are given two numeric vectors of scores and guesses
#' of equal length, where each index shows a match. Return a vector of the same
#' length denoting how far off each guess was. If they have guessed correctly,
#' the value is 0, and if not, the value is the absolute difference between the
#' guess and the score.
#'
#' @param game A numeric vector of whole numbers, the scores of the matches.
#' @param guess A numeric vector of whole numbers, the guesses, of the same
#'   length as `game`.
#' @return A numeric vector of the same length as `game` (`numeric(0)` if there
#'   are no matches).
#'
#' @examples
#' compare(c(1, 2, 3, 4, 5, 1), c(1, 2, 3, 4, 2, -2))  # c(0, 0, 0, 0, 3, 3)
#' compare(c(0, 5, 0, 0, 0, 4), c(4, 1, 1, 0, 0, -2))  # c(4, 4, 1, 0, 0, 6)
compare <- function(game, guess) {
  stop("not implemented")
}
