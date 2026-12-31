fun check(c: Int, sentence: String, expected: String) {
    val result = wordsInSentence(sentence)
    if (result != expected) {
        throw AssertionError("case $c: result \"$result\", expected \"$expected\"")
    }
}
