def check(c: Int, game: List[Long], guess: List[Long], expected: List[Long]): Unit = {
  val result = compare(game, guess)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
