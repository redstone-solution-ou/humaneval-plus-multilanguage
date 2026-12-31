fun check(c: Int, n: Long, expected: Pair<Long, Long>) {
    val result = evenOddPalindrome(n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
