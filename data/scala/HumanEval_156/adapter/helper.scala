def check(c: Int, number: Long, expected: String): Unit = {
  val result = intToMiniRoman(number)
  if (result != expected) {
    throw new AssertionError(s"case $c: got \"" + result + "\", expected \"" + expected + "\"")
  }
}
