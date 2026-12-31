fun check(c: Int, text: String, expected: Boolean) {
    val result = checkIfLastCharIsALetter(text)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
