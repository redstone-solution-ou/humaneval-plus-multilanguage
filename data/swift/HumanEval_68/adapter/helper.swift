import Foundation

func check(_ c: Int, _ nodes: [Int], _ expected: [Int]) {
    let result = pluck(nodes)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
