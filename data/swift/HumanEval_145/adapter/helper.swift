import Foundation

func check(_ c: Int, _ nums: [Int], _ expected: [Int]) {
    let result = orderByPoints(nums)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
