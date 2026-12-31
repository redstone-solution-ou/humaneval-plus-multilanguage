def check(c: Int, date: String, expected: Boolean): Unit = {
  val result = validDate(date)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
