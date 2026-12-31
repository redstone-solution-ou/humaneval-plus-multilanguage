fun check(c: Int, lst: List<Long>, expected: Long) {
    val result = add(lst)
    if (result != expected) {
        throw AssertionError("case $c: add($lst) returned $result, expected $expected")
    }
}
