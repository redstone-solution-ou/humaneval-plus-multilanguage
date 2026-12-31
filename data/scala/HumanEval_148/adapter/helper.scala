def check(c: Int, planet1: String, planet2: String, expected: List[String]): Unit = {
  val result = planetsBetween(planet1, planet2)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
