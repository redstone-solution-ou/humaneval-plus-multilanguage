fun check(c: Int, word: String, expected: String) {
    val result = getClosestVowel(word)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
