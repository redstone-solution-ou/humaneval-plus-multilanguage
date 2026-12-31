def check(c: Int, n: Long, expected: BigInt): Unit = {
  val result: BigInt = startsOneEnds(n)
  if (result != expected)
    throw new AssertionError(s"case $c: startsOneEnds($n) returned $result, expected $expected")
}
