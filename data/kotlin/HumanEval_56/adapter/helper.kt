fun check(c: Int, brackets: String, expected: Boolean) {
    val result = correctBracketing(brackets)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
