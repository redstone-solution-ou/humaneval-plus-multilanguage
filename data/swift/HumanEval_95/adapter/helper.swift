func check(_ c: Int, _ dict: [AnyHashable: Any], _ expected: Bool) {
    let result = checkDictCase(dict)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
