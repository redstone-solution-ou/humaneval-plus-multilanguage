fun check(c: Int, n: Long, m: Long, expected: Any) {
    val result = roundedAvg(n, m)
    if (result != expected) {
        throw AssertionError(
            "case $c: roundedAvg($n, $m) returned $result (${result::class.simpleName}), " +
                "expected $expected (${expected::class.simpleName})"
        )
    }
}
