func check(_ c: Int, _ fileName: String, _ expected: String) {
    let result = fileNameCheck(fileName)
    if !result.unicodeScalars.elementsEqual(expected.unicodeScalars) {
        print("case \(c): got \(result.debugDescription), expected \(expected.debugDescription)")
        exit(1)
    }
}
