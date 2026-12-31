import java.math.BigInteger

fun check(c: Int, operators: List<String>, operands: List<Long>, expected: BigInteger) {
    val result = doAlgebra(operators, operands)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
