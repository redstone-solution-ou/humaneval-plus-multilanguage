fun check(c: Int, string: String, expected: Long) {
    val result = countDistinctCharacters(string)
    if (result != expected) {
        throw AssertionError("case $c: result $result, expected $expected")
    }
}
