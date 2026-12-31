import Foundation

func check(_ c: Int, _ numbers: [Int], _ expected: Int) {
    let result = search(numbers)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
