fun check(c: Int, words: List<String>, expected: List<String>) {
    val result = sortedListSum(words)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
