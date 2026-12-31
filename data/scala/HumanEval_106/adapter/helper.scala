def check(c: Int, n: Int, expected: List[BigInt]): Unit = {
  val result = f(n)
  if (result != expected)
    throw new AssertionError(s"case $c: f($n) returned $result, expected $expected")
}
