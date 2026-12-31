def check(c: Int, x: Double, y: Double, z: Double, expected: Boolean): Unit = {
  val result = rightAngleTriangle(x, y, z)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
