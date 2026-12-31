def check(c: Int, text: String, expected: Option[String]): Unit = {
  val result = stringToMd5(text)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
