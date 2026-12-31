import java.math.BigInteger

fun check(c: Int, value: String, expected: BigInteger) {
    val result = closestInteger(value)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
