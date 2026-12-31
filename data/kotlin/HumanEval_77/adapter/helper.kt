import java.math.BigInteger

fun check(c: Int, a: BigInteger, expected: Boolean) {
    val result = isCube(a)
    if (result != expected) {
        throw AssertionError("case $c: isCube($a) returned $result, expected $expected")
    }
}
