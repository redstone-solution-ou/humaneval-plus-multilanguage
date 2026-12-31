fun check(c: Int, game: List<Long>, guess: List<Long>, expected: List<Long>) {
    val result = compare(game, guess)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
