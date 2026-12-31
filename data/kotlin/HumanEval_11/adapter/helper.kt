fun check(c: Int, a: String, b: String, expected: String) {
    val result = stringXor(a, b)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
