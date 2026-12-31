fun check(c: Int, number: Long, need: Long, remaining: Long, expected: List<Long>) {
    val result = eat(number, need, remaining)
    if (result != expected) {
        throw AssertionError("case $c: eat($number, $need, $remaining) returned $result, expected $expected")
    }
}
