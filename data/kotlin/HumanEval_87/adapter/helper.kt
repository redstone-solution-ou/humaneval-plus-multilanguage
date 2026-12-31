fun check(c: Int, lst: List<List<Long>>, x: Long, expected: List<Pair<Long, Long>>) {
    val result = getRow(lst, x)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
