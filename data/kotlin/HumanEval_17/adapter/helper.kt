fun check(c: Int, musicString: String, expected: List<Long>) {
    val result = parseMusic(musicString)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
