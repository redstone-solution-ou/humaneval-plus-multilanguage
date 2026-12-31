fun check(c: Int, lst1: List<Long>, lst2: List<Long>, expected: String) {
    val result = exchange(lst1, lst2)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
