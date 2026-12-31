fun check(c: Int, numbers: List<Double>, expected: Long) {
    val result = sumSquares(numbers)
    if (result != expected) {
        throw AssertionError("case $c: sumSquares($numbers) returned $result, expected $expected")
    }
}
