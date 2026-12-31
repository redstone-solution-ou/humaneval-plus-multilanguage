def check(c: Int, dict: Map[String, Any], expected: Boolean): Unit = {
  val result = checkDictCase(dict)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
