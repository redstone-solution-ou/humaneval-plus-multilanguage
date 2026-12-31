fun check(c: Int, text: String, expected: Map<String, Long>) {
    val result = histogram(text)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
