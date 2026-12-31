fun check(c: Int, x: String, n: String, expected: Boolean) {
    val result = simplify(x, n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
