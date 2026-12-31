import Foundation

/// Returns the string encoded by cycling groups of three characters.
///
/// A character is a Unicode scalar.
func encodeCyclic(_ s: String) -> String {
    let scalars = Array(s.unicodeScalars)
    var result = String.UnicodeScalarView()
    // Split the string into groups, each of length 3.
    for start in stride(from: 0, to: scalars.count, by: 3) {
        let group = scalars[start..<min(start + 3, scalars.count)]
        // Cycle the elements in each group, unless the group has fewer than 3 elements.
        if group.count == 3 {
            result.append(contentsOf: group.dropFirst())
            result.append(group[start])
        } else {
            result.append(contentsOf: group)
        }
    }
    return String(result)
}

/// Takes as input a string encoded with the `encodeCyclic` function and returns the decoded string.
///
/// A character is a Unicode scalar.
func decodeCyclic(_ s: String) -> String {
    let scalars = Array(s.unicodeScalars)
    var result = String.UnicodeScalarView()
    for start in stride(from: 0, to: scalars.count, by: 3) {
        let group = scalars[start..<min(start + 3, scalars.count)]
        // Move the last element of each full group back to the front.
        if group.count == 3 {
            result.append(group[start + 2])
            result.append(contentsOf: group.dropLast())
        } else {
            result.append(contentsOf: group)
        }
    }
    return String(result)
}
