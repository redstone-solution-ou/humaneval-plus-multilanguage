fun check(c: Int, s: String, expected: String) {
    val result = decodeCyclic(s)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
