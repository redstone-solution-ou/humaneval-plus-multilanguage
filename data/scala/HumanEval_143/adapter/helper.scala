def check(c: Int, sentence: String, expected: String): Unit = {
  val result = wordsInSentence(sentence)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
