fun check(c: Int, words: List<String>, expected: String) {
    val result = findMax(words)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
