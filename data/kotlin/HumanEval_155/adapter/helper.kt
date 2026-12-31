import java.math.BigInteger

fun check(c: Int, num: BigInteger, expected: Pair<Long, Long>) {
    val result = evenOddCount(num)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
