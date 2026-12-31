package solution

// Encrypt returns s encrypted with the alphabet being rotated.
// The alphabet is rotated so that each lowercase letter shifts down by
// two multiplied by two places, wrapping around from 'z' to 'a'.
// All other characters are left unchanged.
//
// For example:
//
//	Encrypt("hi") returns "lm"
//	Encrypt("asdfghjkl") returns "ewhjklnop"
//	Encrypt("gf") returns "kj"
//	Encrypt("et") returns "ix"
func Encrypt(s string) string {
	const shift = 2 * 2
	out := []byte(s)
	for i, b := range out {
		if 'a' <= b && b <= 'z' {
			out[i] = 'a' + (b-'a'+shift)%26
		}
	}
	return string(out)
}
