fun check(c: Int, numbers: List<Double>, threshold: Double, expected: Boolean) {
    val result = belowThreshold(numbers, threshold)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
