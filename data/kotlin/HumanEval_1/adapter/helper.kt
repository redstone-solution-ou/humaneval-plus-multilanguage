fun check(c: Int, parenString: String, expected: List<String>) {
    val result = separateParenGroups(parenString)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
