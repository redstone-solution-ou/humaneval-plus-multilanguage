fun check(c: Int, txt: String, expected: SplitResult) {
    val result = splitWords(txt)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
