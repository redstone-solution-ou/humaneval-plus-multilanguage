/// Given an array of strings, where each string consists of only digits, returns an array of strings.
///
/// Each element `i` of the output should be
/// `"the number of odd elements in the string i of the input."`
/// where all the i's should be replaced by the number of odd digits
/// in the i'th string of the input.
///
/// Examples:
///
///     oddCount(["1234567"])
///     // ["the number of odd elements 4n the str4ng 4 of the 4nput."]
///
///     oddCount(["3", "11111111"])
///     // ["the number of odd elements 1n the str1ng 1 of the 1nput.",
///     //  "the number of odd elements 8n the str8ng 8 of the 8nput."]
func oddCount(_ strings: [String]) -> [String] {
    return strings.map { string in
        var n = 0
        for scalar in string.unicodeScalars {
            switch scalar {
            case "1", "3", "5", "7", "9":
                n += 1
            default:
                break
            }
        }
        return "the number of odd elements \(n)n the str\(n)ng \(n) of the \(n)nput."
    }
}
