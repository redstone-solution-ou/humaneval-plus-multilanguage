fun check(c: Int, string: String, expected: String) {
    val result = flipCase(string)
    if (result != expected) {
        throw AssertionError("case $c: result \"$result\", expected \"$expected\"")
    }
}
