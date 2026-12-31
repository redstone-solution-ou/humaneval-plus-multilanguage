fun check(c: Int, x: Long, y: Long, expected: Long) {
    val result = chooseNum(x, y)
    if (result != expected) {
        throw AssertionError("case $c: chooseNum($x, $y) returned $result, expected $expected")
    }
}
