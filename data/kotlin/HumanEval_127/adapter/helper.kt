fun check(c: Int, interval1: Pair<Long, Long>, interval2: Pair<Long, Long>, expected: String) {
    val result = intersection(interval1, interval2)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
