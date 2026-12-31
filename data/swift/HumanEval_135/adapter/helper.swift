import Foundation

func check(_ c: Int, _ arr: [Double], _ expected: Int) {
    let result = canArrange(arr)
    if result != expected {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
