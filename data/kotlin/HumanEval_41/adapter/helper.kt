fun check(c: Int, n: Long, expected: Long) {
    val result = carRaceCollision(n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
