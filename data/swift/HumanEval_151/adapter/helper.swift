import Foundation

func check(_ c: Int, _ numbers: [Number], _ expected: Int) {
    let result = doubleTheDifference(numbers)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
