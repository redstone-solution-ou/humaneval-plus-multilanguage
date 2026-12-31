def check(c: Int, n: Long, expected: BigInt): Unit = {
  val result = fib4(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: fib4($n) returned $result, expected $expected")
  }
}
