fun check(c: Int, fileName: String, expected: String) {
    val result = fileNameCheck(fileName)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
