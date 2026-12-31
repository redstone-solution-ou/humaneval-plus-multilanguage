/// Finds the strongest extension of a class.
///
/// You are given the name of a class and a list of extensions. The extensions
/// are to be used to load additional classes to the class. The strength of an
/// extension is `CAP - SM`, where `CAP` is the number of uppercase letters in
/// the extension's name, and `SM` is the number of lowercase letters in the
/// extension's name.
///
/// Find the strongest extension and return a string in this format:
/// `ClassName.StrongestExtensionName`. If two or more extensions have the same
/// strength, choose the one that comes first in the list.
///
/// For example, given `"Slices"` as the class and the extensions
/// `["SErviNGSliCes", "Cheese", "StuFfed"]`, return `"Slices.SErviNGSliCes"`,
/// since `"SErviNGSliCes"` is the strongest extension (its strength is -1).
///
/// Example:
///
///     strongestExtension(className: "my_class", extensions: ["AA", "Be", "CC"])
///     // "my_class.AA"
///
/// - Parameters:
///   - className: The name of the class.
///   - extensions: The names of the extensions. The list is not empty.
/// - Returns: The class name and the name of the strongest extension, joined
///   by a period.
func strongestExtension(className: String, extensions: [String]) -> String {
    var strongest = extensions[0]
    var maxStrength = strength(of: strongest)
    for candidate in extensions.dropFirst() {
        let candidateStrength = strength(of: candidate)
        // A strict comparison keeps the first extension on a tie.
        if candidateStrength > maxStrength {
            strongest = candidate
            maxStrength = candidateStrength
        }
    }
    return "\(className).\(strongest)"
}

/// The number of uppercase letters minus the number of lowercase letters.
private func strength(of name: String) -> Int {
    var result = 0
    for scalar in name.unicodeScalars {
        if scalar.properties.isUppercase {
            result += 1
        } else if scalar.properties.isLowercase {
            result -= 1
        }
    }
    return result
}
