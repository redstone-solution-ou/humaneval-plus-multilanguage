fun check(c: Int, num: String, expected: Long) {
    val result = hexKey(num)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
