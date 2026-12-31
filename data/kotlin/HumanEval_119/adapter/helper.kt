fun check(c: Int, parts: List<String>, expected: String) {
    val result = matchParens(parts)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
