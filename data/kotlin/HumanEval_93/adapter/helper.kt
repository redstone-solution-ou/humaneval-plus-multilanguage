fun check(c: Int, message: String, expected: String) {
    val result = encode(message)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
