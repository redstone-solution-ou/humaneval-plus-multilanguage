fun check(c: Int, n: Long, expected: String) {
    val result = stringSequence(n)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
