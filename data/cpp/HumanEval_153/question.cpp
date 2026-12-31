#include <stdexcept>
#include <string>
#include <vector>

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
    throw std::logic_error("not implemented");
}
