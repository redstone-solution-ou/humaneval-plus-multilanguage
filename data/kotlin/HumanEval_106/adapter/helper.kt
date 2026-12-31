import java.math.BigInteger

fun check(c: Int, n: Long, expected: List<BigInteger>) {
    val result = f(n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
