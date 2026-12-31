module Solution

/// <summary>
/// Given the name of a class and a list of extensions, finds the strongest extension
/// and returns a string in the format <c>ClassName.StrongestExtensionName</c>.
/// </summary>
/// <remarks>
/// The extensions are to be used to load additional classes to the class.
/// The strength of an extension is CAP - SM, where CAP is the number of uppercase
/// letters in the extension's name and SM is the number of lowercase letters in the
/// extension's name.
///
/// If two or more extensions have the same strength, choose the one that comes first
/// in the list. The list of extensions is never empty.
///
/// For example, given the class "Slices" and the extensions
/// [ "SErviNGSliCes"; "Cheese"; "StuFfed" ], the result is "Slices.SErviNGSliCes",
/// since "SErviNGSliCes" is the strongest extension (its strength is -1).
/// </remarks>
/// <example>
/// <code>
/// strongestExtension "my_class" [ "AA"; "Be"; "CC" ] = "my_class.AA"
/// </code>
/// </example>
let strongestExtension (className: string) (extensions: string list) : string =
    failwith "not implemented"
