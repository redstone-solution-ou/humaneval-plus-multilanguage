#include <stdexcept>
#include <string>
#include <vector>

static int extension_strength(const std::string& name) {
    int strength = 0;
    for (char ch : name) {
        if (ch >= 'A' && ch <= 'Z') {
            ++strength;
        } else if (ch >= 'a' && ch <= 'z') {
            --strength;
        }
    }
    return strength;
}

/// Finds the strongest extension of a class.
///
/// You are given the name of a class and a list of extensions. The extensions
/// are to be used to load additional classes to the class. The strength of an
/// extension is CAP - SM, where CAP is the number of uppercase letters in the
/// extension's name, and SM is the number of lowercase letters in the
/// extension's name.
///
/// Returns a string in the format "ClassName.StrongestExtensionName".
/// If two or more extensions have the same strength, the one that comes first
/// in the list is chosen.
///
/// For example, given "Slices" as the class and the extensions
/// {"SErviNGSliCes", "Cheese", "StuFfed"}, the result is
/// "Slices.SErviNGSliCes", since "SErviNGSliCes" is the strongest extension
/// (its strength is -1).
///
/// The list of extensions is not empty.
///
/// Example:
///   strongest_extension("my_class", {"AA", "Be", "CC"}) == "my_class.AA"
std::string strongest_extension(const std::string& class_name, const std::vector<std::string>& extensions) {
    if (extensions.empty()) {
        throw std::invalid_argument("extensions must not be empty");
    }
    std::size_t best = 0;
    int best_strength = extension_strength(extensions[0]);
    for (std::size_t i = 1; i < extensions.size(); ++i) {
        const int strength = extension_strength(extensions[i]);
        if (strength > best_strength) {
            best = i;
            best_strength = strength;
        }
    }
    return class_name + "." + extensions[best];
}
