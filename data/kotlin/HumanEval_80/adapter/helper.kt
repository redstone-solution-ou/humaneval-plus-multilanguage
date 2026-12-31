fun check(c: Int, s: String, expected: Boolean) {
    val result = isHappy(s)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
