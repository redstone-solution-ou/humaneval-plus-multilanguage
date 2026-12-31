def check(c: Int, strings: List[String], prefix: String, expected: List[String]): Unit = {
  val result = filterByPrefix(strings, prefix)
  if (result != expected) {
    def show(xs: List[String]): String = xs.map(x => "\"" + x + "\"").mkString("List(", ", ", ")")
    throw new AssertionError(s"case $c: got ${show(result)}, expected ${show(expected)}")
  }
}
