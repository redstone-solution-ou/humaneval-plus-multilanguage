import java.math.BigInteger

fun check(c: Int, n: Long, expected: BigInteger) {
    val result = specialFactorial(n)
    if (result != expected) {
        throw AssertionError("case $c: specialFactorial($n) returned $result, expected $expected")
    }
}
