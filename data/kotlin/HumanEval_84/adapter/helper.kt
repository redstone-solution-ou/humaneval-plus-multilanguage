fun check(c: Int, n: Long, expected: String) {
    val result = solve(n)
    if (result != expected) {
        throw AssertionError("case $c: solve($n) returned \"$result\", expected \"$expected\"")
    }
}
