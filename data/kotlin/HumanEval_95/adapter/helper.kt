fun check(c: Int, map: Map<*, *>, expected: Boolean) {
    val result = checkDictCase(map)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
