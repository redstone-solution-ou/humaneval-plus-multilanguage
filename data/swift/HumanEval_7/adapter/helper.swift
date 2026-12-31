import Foundation

func sameStrings(_ a: [String], _ b: [String]) -> Bool {
    // Compare scalars: String's == also accepts canonically equivalent strings.
    return a.count == b.count
        && zip(a, b).allSatisfy { $0.unicodeScalars.elementsEqual($1.unicodeScalars) }
}

func check(_ c: Int, _ strings: [String], _ substring: String, _ expected: [String]) {
    let result = filterBySubstring(strings, substring: substring)
    if !sameStrings(result, expected) {
        print("case \(c): got \(result), expected \(expected)")
        exit(1)
    }
}
