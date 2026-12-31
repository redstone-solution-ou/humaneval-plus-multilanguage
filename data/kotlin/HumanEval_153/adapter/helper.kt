fun check(c: Int, className: String, extensions: List<String>, expected: String) {
    val result = strongestExtension(className, extensions)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
