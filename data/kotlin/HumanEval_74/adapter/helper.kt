fun check(c: Int, lst1: List<String>, lst2: List<String>, expected: List<String>) {
    val result = totalMatch(lst1, lst2)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
