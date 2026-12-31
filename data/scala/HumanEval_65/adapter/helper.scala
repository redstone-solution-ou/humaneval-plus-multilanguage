def check(c: Int, x: BigInt, shift: BigInt, expected: String): Unit = {
  val result = circularShift(x, shift)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
