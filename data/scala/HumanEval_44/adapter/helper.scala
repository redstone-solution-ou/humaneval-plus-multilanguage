def check(c: Int, x: Long, base: Long, expected: String): Unit = {
  val result = changeBase(x, base)
  if (result != expected)
    throw new AssertionError(s"case $c: changeBase($x, $base) returned \"$result\", expected \"$expected\"")
}
