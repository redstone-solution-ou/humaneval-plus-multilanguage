import java.math.BigInteger

fun check(c: Int, n: BigInteger, expected: List<BigInteger>) {
    val result = getOddCollatz(n)
    if (result != expected) {
        throw AssertionError("case $c: getOddCollatz($n) returned $result, expected $expected")
    }
}
