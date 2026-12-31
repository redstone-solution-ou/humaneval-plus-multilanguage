import java.math.BigInteger

fun check(c: Int, numbers: List<BigInteger>, expected: Long) {
    val result = countNums(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
