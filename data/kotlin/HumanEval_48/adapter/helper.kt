fun check(c: Int, text: String, expected: Boolean) {
    val result = isPalindrome(text)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
