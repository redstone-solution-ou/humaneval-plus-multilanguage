func check(_ c: Int, _ className: String, _ extensions: [String], _ expected: String) {
    let result = strongestExtension(className: className, extensions: extensions)
    // Compare the code points: == on String uses canonical equivalence.
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
