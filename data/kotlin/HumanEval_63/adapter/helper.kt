import java.math.BigInteger

fun check(c: Int, n: Long, expected: BigInteger) {
    val result = fibfib(n)
    if (result != expected) {
        throw AssertionError("case $c: fibfib($n) returned $result, expected $expected")
    }
}
