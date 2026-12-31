def check(c: Int, grades: List[Double], expected: List[String]): Unit = {
  val result = numericalLetterGrade(grades)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
