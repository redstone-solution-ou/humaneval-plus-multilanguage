import java.math.BigInteger

fun check(c: Int, values: List<Any?>, expected: List<BigInteger>) {
    val result = filterIntegers(values)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
