fun check(c: Int, x: Long, base: Long, expected: String) {
    val result = changeBase(x, base)
    if (result != expected) {
        throw AssertionError("case $c: changeBase($x, $base) returned \"$result\", expected \"$expected\"")
    }
}
