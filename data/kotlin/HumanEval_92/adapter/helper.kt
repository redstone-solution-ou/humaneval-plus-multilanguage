fun check(c: Int, x: Number, y: Number, z: Number, expected: Boolean) {
    val result = anyInt(x, y, z)
    if (result != expected) {
        throw AssertionError("case $c: anyInt($x, $y, $z) returned $result, expected $expected")
    }
}
