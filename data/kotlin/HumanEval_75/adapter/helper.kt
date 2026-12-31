fun check(c: Int, a: Long, expected: Boolean) {
    val result = isMultiplyPrime(a)
    if (result != expected) {
        throw AssertionError("case $c: isMultiplyPrime($a) returned $result, expected $expected")
    }
}
