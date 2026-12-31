fun check(c: Int, n: Long, expected: Boolean) {
    val result = isPrime(n)
    if (result != expected) {
        throw AssertionError("case $c: isPrime($n) returned $result, expected $expected")
    }
}
