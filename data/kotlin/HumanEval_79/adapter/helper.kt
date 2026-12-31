import java.math.BigInteger

fun check(c: Int, decimal: BigInteger, expected: String) {
    val result = decimalToBinary(decimal)
    if (result != expected) {
        throw AssertionError("case $c: got \"$result\", expected \"$expected\"")
    }
}
