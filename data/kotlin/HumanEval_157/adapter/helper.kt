fun check(c: Int, sideA: Double, sideB: Double, sideC: Double, expected: Boolean) {
    val result = isRightAngledTriangle(sideA, sideB, sideC)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
