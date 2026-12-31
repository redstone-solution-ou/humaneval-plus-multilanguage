package solution

// StrongestExtension is given the name of a class and a list of extensions.
// The extensions are to be used to load additional classes to the class.
//
// The strength of an extension is CAP - SM, where CAP is the number of
// uppercase letters in the extension's name and SM is the number of lowercase
// letters in the extension's name.
//
// StrongestExtension finds the strongest extension and returns a string in the
// format ClassName.StrongestExtensionName. If two or more extensions have the
// same strength, it chooses the one that comes first in the list.
//
// For example, given "Slices" as the class and the extensions
// []string{"SErviNGSliCes", "Cheese", "StuFfed"}, it returns
// "Slices.SErviNGSliCes", since "SErviNGSliCes" is the strongest extension
// (its strength is -1).
//
// Example:
//
//	StrongestExtension("my_class", []string{"AA", "Be", "CC"}) == "my_class.AA"
func StrongestExtension(className string, extensions []string) string {
	panic("not implemented")
}
