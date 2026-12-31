// The expected value is a decimal string, because it can exceed 64 bits.
func check(_ c: Int, _ n: Int, _ expectedText: String) {
    guard let expected = Int128(expectedText) else {
        print("case \(c): invalid expected value \(expectedText)")
        exit(1)
    }
    let result: Int128 = fibfib(n)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
