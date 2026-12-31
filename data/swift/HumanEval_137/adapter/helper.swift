func matches(_ result: RealNumber?, _ expected: RealNumber?) -> Bool {
    switch (result, expected) {
    case (nil, nil):
        return true
    case (.some(.int(let r)), .some(.int(let e))):
        return r == e
    case (.some(.double(let r)), .some(.double(let e))):
        return r == e || abs(r - e) <= 1e-06 + 1e-7 * abs(e)
    case (.some(.string(let r)), .some(.string(let e))):
        return Array(r.unicodeScalars) == Array(e.unicodeScalars)
    default:
        return false
    }
}

func check(_ c: Int, _ a: RealNumber, _ b: RealNumber, _ expected: RealNumber?) {
    let result = compareOne(a, b)
    if !matches(result, expected) {
        print("case \(c): got \(String(describing: result)), expected \(String(describing: expected))")
        exit(1)
    }
}
