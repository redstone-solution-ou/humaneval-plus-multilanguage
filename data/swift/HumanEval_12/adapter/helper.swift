// Compares code points, because == on String uses canonical equivalence.
func sameScalars(_ a: String?, _ b: String?) -> Bool {
    switch (a, b) {
    case (nil, nil):
        return true
    case let (x?, y?):
        return x.unicodeScalars.elementsEqual(y.unicodeScalars)
    default:
        return false
    }
}

func describe(_ value: String?) -> String {
    guard let value = value else { return "nil" }
    let scalars = value.unicodeScalars.map { $0.escaped(asASCII: true) }
    return "\"" + scalars.joined() + "\""
}

func check(_ c: Int, _ strings: [String], _ expected: String?) {
    let result = longest(strings)
    if !sameScalars(result, expected) {
        print("case \(c): got \(describe(result)), expected \(describe(expected))")
        exit(1)
    }
}
