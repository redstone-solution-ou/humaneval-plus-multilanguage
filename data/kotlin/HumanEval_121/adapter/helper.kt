fun check(c: Int, lst: List<Long>, expected: Long) {
    val result = solution(lst)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
