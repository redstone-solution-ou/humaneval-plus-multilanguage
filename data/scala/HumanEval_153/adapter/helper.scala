def check(c: Int, className: String, extensions: List[String], expected: String): Unit = {
  val result = strongestExtension(className, extensions)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
