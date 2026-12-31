func closeEnough(_ result: Double, _ expected: Double) -> Bool {
    if result == expected || (result.isNaN && expected.isNaN) {
        return true
    }
    if !result.isFinite || !expected.isFinite {
        return false
    }
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check<T: Comparable & Hashable>(_ c: Int, _ l: [T], _ expected: [T]) {
    let result = unique(l)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}

func check(_ c: Int, _ l: [Double], _ expected: [Double]) {
    let result = unique(l)
    if result.count != expected.count || !zip(result, expected).allSatisfy({ closeEnough($0, $1) }) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
