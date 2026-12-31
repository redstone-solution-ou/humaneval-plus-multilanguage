package solution

import (
	"strings"
	"unicode/utf8"
)

// HowManyTimes returns the number of times substr can be found in s,
// counting overlapping occurrences.
//
// If substr is empty, HowManyTimes returns 1 + the number of Unicode code
// points in s.
//
// Examples:
//
//	HowManyTimes("", "a")      // 0
//	HowManyTimes("aaa", "a")   // 3
//	HowManyTimes("aaaa", "aa") // 3
func HowManyTimes(s, substr string) int {
	if substr == "" {
		return utf8.RuneCountInString(s) + 1
	}
	count := 0
	for i := 0; i+len(substr) <= len(s); i++ {
		if strings.HasPrefix(s[i:], substr) {
			count++
		}
	}
	return count
}
