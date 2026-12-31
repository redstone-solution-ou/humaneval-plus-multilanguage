import java.math.BigInteger

fun check(c: Int, numbers: List<Long>, expected: BigInteger) {
    val result = sumSquares(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
