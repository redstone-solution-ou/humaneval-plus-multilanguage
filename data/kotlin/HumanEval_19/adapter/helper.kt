fun check(c: Int, numbers: String, expected: String) {
    val result = sortNumbers(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
