fun check(c: Int, text: String, expected: String?) {
    val result = stringToMd5(text)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
