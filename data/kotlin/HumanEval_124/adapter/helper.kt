fun check(c: Int, date: String, expected: Boolean) {
    val result = validDate(date)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
