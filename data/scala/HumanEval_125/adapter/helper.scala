def check(c: Int, txt: String, expected: Either[Long, List[String]]): Unit = {
  val result = splitWords(txt)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
