import java.math.BigInteger

fun check(c: Int, n: Long, expected: BigInteger) {
    val result = startsOneEnds(n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
