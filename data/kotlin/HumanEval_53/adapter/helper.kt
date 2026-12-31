import java.math.BigInteger

fun check(c: Int, x: BigInteger, y: BigInteger, expected: BigInteger) {
    val result = add(x, y)
    if (result != expected) {
        throw AssertionError("case $c: add($x, $y) returned $result, expected $expected")
    }
}
