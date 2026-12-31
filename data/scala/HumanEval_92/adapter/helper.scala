def check(c: Int, x: Long | Double, y: Long | Double, z: Long | Double, expected: Boolean): Unit = {
  val result = anyInt(x, y, z)
  if (result != expected)
    throw new AssertionError(s"case $c: anyInt($x, $y, $z) returned $result, expected $expected")
}
