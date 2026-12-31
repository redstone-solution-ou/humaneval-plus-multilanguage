package solution

import (
	"crypto/md5"
	"encoding/hex"
)

// StringToMD5 returns the MD5 hash of the UTF-8 bytes of text, as a string of
// 32 lowercase hexadecimal digits, and true.
// If text is the empty string, there is no hash: it returns "" and false.
//
// Example:
//
//	StringToMD5("Hello world") // "3e25960a79dbc69b674cd4ec67a72c62", true
//	StringToMD5("")            // "", false
func StringToMD5(text string) (hash string, ok bool) {
	if text == "" {
		return "", false
	}
	sum := md5.Sum([]byte(text))
	return hex.EncodeToString(sum[:]), true
}
