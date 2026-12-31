func isClose(_ result: Double, _ expected: Double) -> Bool {
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ l: [Double], _ expected: [Double]) {
    let result = incrList(l)
    var ok = result.count == expected.count
    if ok {
        for i in 0..<expected.count {
            if !isClose(result[i], expected[i]) {
                ok = false
                break
            }
        }
    }
    if !ok {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
