fun check(c: Int, string: String, expected: String) {
    val result = makePalindrome(string)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
