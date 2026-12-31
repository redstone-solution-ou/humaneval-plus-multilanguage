fun check(c: Int, parenString: String, expected: List<Long>) {
    val result = parseNestedParens(parenString)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
