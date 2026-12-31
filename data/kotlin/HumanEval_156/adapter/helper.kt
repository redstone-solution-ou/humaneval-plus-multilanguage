fun check(c: Int, number: Long, expected: String) {
    val result = intToMiniRoman(number)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
