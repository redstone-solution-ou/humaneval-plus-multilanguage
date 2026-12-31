import java.math.BigInteger

fun check(c: Int, n: BigInteger, expected: BigInteger) {
    val result = digits(n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
