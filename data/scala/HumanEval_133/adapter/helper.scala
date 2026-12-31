def check(c: Int, numbers: List[Double], expected: Long): Unit = {
  val result = sumSquares(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: sumSquares($numbers) returned $result, expected $expected")
}
