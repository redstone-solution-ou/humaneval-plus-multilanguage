package solution

// IsHappy reports whether the string s is happy.
//
// A string is happy if it is at least 3 characters (runes) long and every 3
// consecutive characters are distinct.
//
// For example:
//
//	IsHappy("a")    // false
//	IsHappy("aa")   // false
//	IsHappy("abcd") // true
//	IsHappy("aabb") // false
//	IsHappy("adb")  // true
//	IsHappy("xyy")  // false
func IsHappy(s string) bool {
	r := []rune(s)
	if len(r) < 3 {
		return false
	}
	for i := 2; i < len(r); i++ {
		if r[i] == r[i-1] || r[i] == r[i-2] || r[i-1] == r[i-2] {
			return false
		}
	}
	return true
}
