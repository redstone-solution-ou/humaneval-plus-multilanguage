fun check(c: Int, s0: String, s1: String, expected: Boolean) {
    val result = sameChars(s0, s1)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
