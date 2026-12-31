def check(c: Int, n: Long, expected: String): Unit = {
  val result = solve(n)
  if (result != expected)
    throw new AssertionError(s"case $c: solve($n) returned \"$result\", expected \"$expected\"")
}
