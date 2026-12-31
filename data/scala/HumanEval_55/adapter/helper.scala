def check(c: Int, n: Long, expected: Long): Unit = {
  val result: Long = fib(n)
  if (result != expected)
    throw new AssertionError(s"case $c: fib($n) returned $result, expected $expected")
}
