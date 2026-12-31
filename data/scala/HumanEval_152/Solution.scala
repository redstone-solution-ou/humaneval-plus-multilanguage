object Solution {

  /** I think we all remember that feeling when the result of some long-awaited
    * event is finally known. The feelings and thoughts you have at that moment are
    * definitely worth noting down and comparing.
    *
    * Your task is to determine if a person correctly guessed the results of a number of matches.
    * You are given two lists of scores and guesses of equal length, where each index shows a match.
    * Return a list of the same length denoting how far off each guess was. If they have guessed
    * correctly, the value is 0, and if not, the value is the absolute difference between the guess
    * and the score.
    *
    * Examples:
    *
    * {{{
    * compare(List(1, 2, 3, 4, 5, 1), List(1, 2, 3, 4, 2, -2)) // List(0, 0, 0, 0, 3, 3)
    * compare(List(0, 5, 0, 0, 0, 4), List(4, 1, 1, 0, 0, -2)) // List(4, 4, 1, 0, 0, 6)
    * }}}
    */
  def compare(game: List[Long], guess: List[Long]): List[Long] =
    game.zip(guess).map { case (score, g) => (score - g).abs }
}
