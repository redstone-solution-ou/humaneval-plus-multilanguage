func check(_ c: Int, _ s: String, _ chars: String, _ expected: (String, Bool)) {
    let actual = reverseDelete(s, chars)
    // Compare by Unicode scalars: String == uses canonical equivalence.
    let sameText = actual.result.unicodeScalars.elementsEqual(expected.0.unicodeScalars)
    if !sameText || actual.isPalindrome != expected.1 {
        print("case \(c): got (\(actual.result.debugDescription), \(actual.isPalindrome)), expected (\(expected.0.debugDescription), \(expected.1))")
        exit(1)
    }
}
