import java.math.BigInteger

fun check(c: Int, n: Long, expected: BigInteger) {
    val result = fib4(n)
    if (result != expected) {
        throw AssertionError("case $c: fib4($n) returned $result, expected $expected")
    }
}
