func check(_ c: Int, _ text: String, _ expected: String?) {
    let result: String? = stringToMD5(text)
    // Compare the UTF-8 bytes: String equality uses canonical equivalence.
    let resultBytes: [UInt8]? = result.map { Array($0.utf8) }
    let expectedBytes: [UInt8]? = expected.map { Array($0.utf8) }
    if resultBytes != expectedBytes {
        print("case \(c): got \(String(reflecting: result)), expected \(String(reflecting: expected))")
        exit(1)
    }
}
