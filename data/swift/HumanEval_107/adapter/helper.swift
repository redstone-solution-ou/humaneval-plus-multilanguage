func check(_ c: Int, _ n: Int, _ expected: (even: Int, odd: Int)) {
    let result = evenOddPalindrome(n)
    if result.even != expected.even || result.odd != expected.odd {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
