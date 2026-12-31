fun check(c: Int, n: Long, expected: Long) {
    val result = fizzBuzz(n)
    if (result != expected) {
        throw AssertionError("case $c: fizzBuzz($n) returned $result, expected $expected")
    }
}
