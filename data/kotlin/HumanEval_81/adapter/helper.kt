fun check(c: Int, grades: List<Double>, expected: List<String>) {
    val result = numericalLetterGrade(grades)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
