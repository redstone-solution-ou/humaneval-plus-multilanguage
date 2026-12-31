/// You are given the name of a class and a non-empty list of extensions.
/// The extensions are to be used to load additional classes to the class.
///
/// The strength of an extension is defined as follows: let `CAP` be the number
/// of uppercase letters in the extension's name, and let `SM` be the number of
/// lowercase letters in the extension's name; the strength is the difference
/// `CAP - SM`.
///
/// Find the strongest extension and return a string in this format:
/// `ClassName.StrongestExtensionName`.
///
/// If two or more extensions have the same strength, choose the one that comes
/// first in the list.
///
/// For example, given `"Slices"` as the class and the extensions
/// `["SErviNGSliCes", "Cheese", "StuFfed"]`, return `"Slices.SErviNGSliCes"`,
/// since `"SErviNGSliCes"` is the strongest extension (its strength is -1).
///
/// # Examples
///
/// ```
/// assert_eq!(strongest_extension("my_class", &["AA", "Be", "CC"]), "my_class.AA");
/// ```
pub fn strongest_extension(class_name: &str, extensions: &[&str]) -> String {
    // `min_by_key` returns the first minimum, so ties go to the earliest item.
    let strongest = extensions
        .iter()
        .min_by_key(|ext| std::cmp::Reverse(strength(ext)))
        .expect("extensions must not be empty");
    format!("{class_name}.{strongest}")
}

fn strength(extension: &str) -> i64 {
    extension
        .chars()
        .map(|ch| {
            if ch.is_uppercase() {
                1
            } else if ch.is_lowercase() {
                -1
            } else {
                0
            }
        })
        .sum()
}
