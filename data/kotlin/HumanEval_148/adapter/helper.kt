fun check(c: Int, planet1: String, planet2: String, expected: List<String>) {
    val result = planetsBetween(planet1, planet2)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
