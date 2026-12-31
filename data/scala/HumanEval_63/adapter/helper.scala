def check(c: Int, n: Long, expected: BigInt): Unit = {
  val result: BigInt = fibfib(n)
  if (result != expected)
    throw new AssertionError(s"case $c: fibfib($n) returned $result, expected $expected")
}
