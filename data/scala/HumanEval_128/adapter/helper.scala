def check(c: Int, arr: List[Long], expected: Option[Long]): Unit = {
  val result = prodSigns(arr)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
