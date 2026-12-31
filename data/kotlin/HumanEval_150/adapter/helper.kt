fun check(c: Int, n: Long, x: Long, y: Long, expected: Long) {
    val result = xOrY(n, x, y)
    if (result != expected) {
        throw AssertionError("case $c: xOrY($n, $x, $y) returned $result, expected $expected")
    }
}
