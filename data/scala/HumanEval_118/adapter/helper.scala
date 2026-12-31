def check(c: Int, word: String, expected: String): Unit = {
  val result = getClosestVowel(word)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
