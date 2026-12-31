fun check(c: Int, grid: List<List<Long>>, capacity: Long, expected: Long) {
    val result = maxFill(grid, capacity)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
