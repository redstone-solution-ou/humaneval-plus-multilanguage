def check(c: Int, txt: String, expected: Boolean): Unit = {
  val result = checkIfLastCharIsALetter(txt)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
