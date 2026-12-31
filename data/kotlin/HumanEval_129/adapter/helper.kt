fun check(c: Int, grid: List<List<Long>>, k: Long, expected: List<Long>) {
    val result = minPath(grid, k)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
