fun check(c: Int, s: String, chars: String, expected: Pair<String, Boolean>) {
    val result = reverseDelete(s, chars)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
