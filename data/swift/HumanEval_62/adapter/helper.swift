import Foundation

func isClose(_ result: Double, _ expected: Double) -> Bool {
    return result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ coefficients: [Double], _ expected: [Double]) {
    let result = derivative(coefficients)
    let matches = result.count == expected.count
        && zip(result, expected).allSatisfy { pair in isClose(pair.0, pair.1) }
    if !matches {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
