def show(strings: List[String]): String =
  strings.map(s => "\"" + s + "\"").mkString("List(", ", ", ")")

def check(c: Int, lst1: List[String], lst2: List[String], expected: List[String]): Unit = {
  val result = totalMatch(lst1, lst2)
  if (result != expected)
    throw new AssertionError(s"case $c: got ${show(result)}, expected ${show(expected)}")
}
