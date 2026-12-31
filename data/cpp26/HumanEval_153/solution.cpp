#include <algorithm>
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

/// You are given the name of a class and a non-empty list of extensions.
/// The extensions are to be used to load additional classes to the class.
///
/// The strength of an extension is defined as follows: let CAP be the number
/// of uppercase letters in the extension's name, and let SM be the number of
/// lowercase letters in the extension's name; the strength is the difference
/// CAP - SM.
///
/// Find the strongest extension and return a string in this format:
/// ClassName.StrongestExtensionName
///
/// If two or more extensions have the same strength, choose the one that
/// comes first in the list.
///
/// For example, given "Slices" as the class and the extensions
/// {"SErviNGSliCes", "Cheese", "StuFfed"}, return "Slices.SErviNGSliCes",
/// since "SErviNGSliCes" is the strongest extension (its strength is -1).
///
/// Example:
///   strongest_extension("my_class", {"AA", "Be", "CC"}) == "my_class.AA"
std::string strongest_extension(const std::string& class_name, const std::vector<std::string>& extensions) {
    // max_element returns the first of several equally strong extensions.
    const auto strongest = std::ranges::max_element(extensions, {}, extension_strength);
    if (strongest == extensions.end()) {
        throw std::invalid_argument("extensions must not be empty");
    }
    return class_name + "." + *strongest;
}
