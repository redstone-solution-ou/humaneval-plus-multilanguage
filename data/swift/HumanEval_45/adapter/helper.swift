import Foundation

func isClose(_ result: Double, _ expected: Double) -> Bool {
    if result == expected { return true }
    if expected.isNaN { return result.isNaN }
    if !result.isFinite || !expected.isFinite { return false }
    return abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

func check(_ c: Int, _ side: Double, _ height: Double, _ expected: Double) {
    let result = triangleArea(side: side, height: height)
    if !isClose(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
