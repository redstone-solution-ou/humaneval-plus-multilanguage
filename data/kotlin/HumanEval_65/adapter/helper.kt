import java.math.BigInteger

fun check(c: Int, x: BigInteger, shift: BigInteger, expected: String) {
    val result = circularShift(x, shift)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
