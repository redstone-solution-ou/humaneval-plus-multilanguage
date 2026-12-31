def check(c: Int, fileName: String, expected: String): Unit = {
  val result = fileNameCheck(fileName)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
