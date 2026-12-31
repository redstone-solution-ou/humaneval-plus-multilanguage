fun check(c: Int, string: String, substring: String, expected: Long) {
    val result = howManyTimes(string, substring)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
