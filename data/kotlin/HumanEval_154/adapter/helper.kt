fun check(c: Int, a: String, b: String, expected: Boolean) {
    val result = cycpatternCheck(a, b)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
