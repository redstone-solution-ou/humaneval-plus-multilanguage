package solution

import "unicode"

// strength returns the number of uppercase letters minus the number of
// lowercase letters in name.
func strength(name string) int {
	s := 0
	for _, r := range name {
		switch {
		case unicode.IsUpper(r):
			s++
		case unicode.IsLower(r):
			s--
		}
	}
	return s
}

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
	if len(extensions) == 0 {
		return className + "."
	}
	best := extensions[0]
	bestStrength := strength(best)
	for _, ext := range extensions[1:] {
		if s := strength(ext); s > bestStrength {
			best, bestStrength = ext, s
		}
	}
	return className + "." + best
}
