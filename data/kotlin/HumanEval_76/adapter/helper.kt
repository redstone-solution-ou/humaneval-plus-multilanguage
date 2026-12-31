import java.math.BigInteger

fun check(c: Int, x: BigInteger, n: BigInteger, expected: Boolean) {
    val result = isSimplePower(x, n)
    if (result != expected) {
        throw AssertionError("case $c: result $result, expected $expected")
    }
}
