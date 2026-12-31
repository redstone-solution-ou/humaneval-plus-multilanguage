package solution

import (
	"math"
	"testing"
	"fmt"
)

var _ = math.Copysign

func check(t *testing.T, c int, lst []string, expected string) {
	t.Helper()
	// Format the input first, in case the solution modifies the slice.
	input := fmt.Sprintf("%q", lst)
	got := MatchParens(lst)
	if got != expected {
		t.Fatalf("case %d: MatchParens(%s) = %q, expected %q", c, input, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{"()(", ")"}, "Yes")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{")", ")"}, "No")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"(()(())", "())())"}, "No")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{")())", "(()()("}, "Yes")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"(())))", "(()())(("}, "Yes")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"()", "())"}, "No")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"(()(", "()))()"}, "Yes")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"((((", "((())"}, "No")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{")(()", "(()("}, "No")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{")(", ")("}, "No")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"(", ")"}, "Yes")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{")", "("}, "Yes")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"(", "("}, "No")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"))", "))"}, "No")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"(", "()())("}, "No")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"()()", "()()()"}, "Yes")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"(())", ")()("}, "No")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"()()", "))"}, "No")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"((", "))"}, "Yes")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"(((", ")))"}, "Yes")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"()", ")()("}, "No")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"())(", "()"}, "No")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"(", "(("}, "No")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"()()()()", "))"}, "No")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"()()()(", "))"}, "No")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"()()()(()())", "))"}, "No")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"", "("}, "No")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"()()(()()()()()", "))"}, "No")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"()()()(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{")()()()(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{")()(", ")()("}, "No")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{")()(", ")())()()()("}, "No")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{")()()()(()()))", "("}, "No")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"()(()()()(()()))()(()())", "))"}, "No")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"((", "("}, "No")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"()(()()()(()()))()(()())", "()(()(()()(()()))()(()())"}, "No")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"())(", "(("}, "No")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"()()", "()()()()()()()"}, "Yes")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"())))(", "(("}, "No")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"", "(("}, "No")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"(((", "("}, "No")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"()(()()()()))()(()())", "))"}, "No")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"())(", "())"}, "No")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"()()", "()()"}, "Yes")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"((", "(("}, "No")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{")()(", ")()))()()()("}, "No")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"(())(", "()"}, "No")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"()()()(", "))())"}, "No")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"))())", "(("}, "No")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"", ""}, "Yes")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"(", "()("}, "No")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"()())((((", ")))"}, "No")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"((", ")()("}, "No")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"()(()()()(()()))()(()())", "()(()(()()(()()())(()())"}, "No")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"((", "()())("}, "No")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"(())(((", "))"}, "No")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"(((", ")"}, "No")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"()()()()()()()", ""}, "Yes")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"()()((", ")()("}, "No")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"((", ")()))()()()("}, "No")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"((", ""}, "No")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"(())", ")))()))("}, "No")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"()()(())())", "))())"}, "No")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"()()()()()()()()()()()", "()()()()()()()"}, "Yes")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"())))(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{")()()()(()()))", "(("}, "Yes")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"()())(())(", "(("}, "No")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"()()()(()())", ")()()()())"}, "No")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"((", "()()()()(()()))("}, "No")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"())(", "())("}, "No")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"((((", "("}, "No")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"(())", "()())()))()()(("}, "No")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"()())((((", "))))"}, "No")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"", "()()(()()()()()"}, "No")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"()()()((", "))())"}, "No")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"()())(())(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{")()()()(()()))", "())))("}, "No")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"", "()"}, "Yes")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{")()))()))))()()(", ")()))()()()("}, "No")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{")()(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"()(()()()()))()(()())", ")()()()())"}, "No")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"())(", ")()"}, "No")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"((", "()()("}, "No")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{")()))()))))()()(", ")()))()(()((())("}, "No")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"(())(", "()())(())((()"}, "No")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"(()(", "()"}, "No")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"(())(((", "()()()()()()()()()()()"}, "No")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"()()()()()()()", "))))"}, "No")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"()()()((", "))("}, "No")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"", "())"}, "No")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{")())()()()(", "()"}, "No")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"()", "()"}, "Yes")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"((", "()()()()()()()()()("}, "No")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"((((", ")()))()))))()()("}, "No")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"(())(", "()()()()()()()()())(())((()"}, "No")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"((", "()())()))()()(("}, "No")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"()())(()))(", ")()()()(()()))"}, "No")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"()(((", "()()(("}, "No")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{")()(", ")()))()()(()("}, "No")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{")()))()()(()((((", "("}, "No")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"())()()()()(", "()"}, "No")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"()()()(", ")()))()()(()(((("}, "No")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"()()()))))((", "))("}, "No")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"()(()()()()))()(()())", "(("}, "No")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"()()((", "()()("}, "No")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"(())", "((("}, "No")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"(()(()()(()()())", ")))()))("}, "No")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"()(()()()(()()))()(()())", "(((("}, "No")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"(((", "()()("}, "No")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"()()()()(()()))(", "(()))((("}, "No")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"())))(", "("}, "No")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"(", "()(()))()"}, "Yes")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"(((((((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"()(((", "))))"}, "No")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{")(()()", "((((((())))"}, "No")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"())()()(", ")))))("}, "No")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"(((())))", "()"}, "Yes")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{")()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{")))))", "((((("}, "Yes")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"((", ")))))((("}, "No")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"(()(", "))))"}, "No")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"())()()(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"(((())))", "(((())))"}, "Yes")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"())()()(", ")))))((("}, "No")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{")()())(", "(()))"}, "No")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"(((())))", "(()))"}, "No")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"())()())))))(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"((((())))))))", "))))"}, "No")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"()(((", ")))))"}, "No")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"((((())))))))", "((((()))))((((()))))))))))"}, "No")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"(", ")))))((("}, "No")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"((()(", "))))"}, "No")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"((((())))))))", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"(", ")))))"}, "No")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"((((())))))))", "((((()))))((((())))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{")))(()()))(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"((((((())))", "))))"}, "No")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{")))(", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"((()((", "))))"}, "Yes")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"((((())))))))", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"(((())))))))((()", "(((())))"}, "No")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"((((((())())", "))))"}, "Yes")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{")))))(((", "())()()("}, "No")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"()(((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"((((())))))))", "((((()))))(()))(()())))()))))))))))((())"}, "No")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"(()(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"(((((", "()"}, "No")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{")()()(", "("}, "No")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"()(((", "((((())))))))))(())"}, "No")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"((((()((((((()))))))", "))))"}, "Yes")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"((((()(()))))))", ")))))"}, "No")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{")()(((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", "))))"}, "No")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"(((()()))", "(((())))"}, "No")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"((((()))))(((((())))))))))))))((())", "((((()))))((((())))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"((((()))))(((((())))))))))))))((())", "()(()))()"}, "No")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"()", "(((())))"}, "Yes")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{")))))(((", "))))"}, "No")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"(()()()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{")))(()()))(((((()))))(((((())))))))))))))((())", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"(()))))(", "))))"}, "No")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{")((((()((((((()))))))))))", "((((("}, "No")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"())()()(", "())()()("}, "No")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"(", "()((((()((()"}, "No")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"((((()))))", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"(((((((", "("}, "No")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"())()()(", "(()("}, "No")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"()((()))(", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"())()())))))(", "()()))("}, "No")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{")()(", "(()))"}, "No")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"(()(", "))))()((("}, "No")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"()((()))(())()()(", "(()("}, "No")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"(((((((", "(("}, "No")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"(()(", "(("}, "No")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"()(((", "()((("}, "No")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"((", "()((((()((()"}, "No")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{")))))", "((()(()()(("}, "Yes")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"((((((()()))((((((()((((((()))))))(())))", "((((((()()))(((())))"}, "No")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"())()()))))", "()()))("}, "No")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"()((()))(", "((((((("}, "No")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{")))(((())))()))(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"(((((((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{")()(", "()"}, "No")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{")(()()", ")))))((("}, "No")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"(()(", ")))))"}, "No")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"((()((()))()()()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{")))))", ")))))"}, "No")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{")()(((", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"(()((", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"((((((())))", ")))))"}, "No")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"())()()))))", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"())()()))(()()))()(", ")))))((("}, "No")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"))))", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{")))))", "()((()))("}, "No")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"(()((", ")()())("}, "No")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"(()(", "(()))"}, "No")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{")(()()", ")(()()"}, "No")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{")))))((", ")))))((("}, "No")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{")()())(", "()((()))(())()()("}, "No")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{")))(()())))(", "))))"}, "No")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"((((()))))((((())))))))))))))((())", "(()))"}, "No")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{")))))", "))))"}, "No")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{")))))((", "(()))))("}, "No")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"((((())))))))", ""}, "No")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"())()())))()())())", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"))))", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"(((((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"((()((()))()()()()(", "()((((()((()"}, "No")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{")()(", "(())))"}, "No")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"((()((", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{"()(((", "()((((((())))))))))(())("}, "No")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"()((()))(", "(((((((()))))(((((())))))))))))))((())(((("}, "No")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"()(()))()", "))))"}, "No")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{")))))", "((((()((((((()))))))"}, "No")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"((((()))))(())", "((((()))))(())"}, "Yes")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"()))))()(((", "()((("}, "No")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"()(((", ")()((("}, "No")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"())(()()(", "(()("}, "No")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{")))))", "))(()))))))"}, "No")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"((((()))))", "(()))"}, "No")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{")()(", "((()("}, "No")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"()((()))(", "((((()()))(((((("}, "No")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"()()))(", "()"}, "No")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"(()(", "((("}, "No")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{")))))((", "()()))("}, "No")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"()))(((())))()))((()(()()((", "((()(()()(("}, "No")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"(()(((((()((((((()))))))", "(()("}, "No")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"))(()))))))", "))(()))))))"}, "No")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"()))()())))))(", "())()())))))("}, "No")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"()((((", "()((((((())))))))))(())("}, "No")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"((((((", "()"}, "No")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"()))()())))))(", "()((("}, "No")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{")))))", "()((("}, "No")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"((((()))))))))))(())", "())()())))))("}, "No")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"())()()))))", "))))"}, "No")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{")))(", "(()(("}, "No")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"(((((((())))", ")))))"}, "No")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"((((()((((((()))))))", "))())))))()((()"}, "No")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"(((((", ")()"}, "No")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{")))))(((", "())()()))(()()))()("}, "No")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"())()()))))", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"()(((", "(())))"}, "No")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{")()(", "((())("}, "No")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"()))))()(((", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"())()())))(((()())))", "))))"}, "No")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{")))))((", "))))))((("}, "No")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"()(((", ")((((()))"}, "No")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{")()()(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"))))", "())()())))))("}, "No")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"))))", "())()()))))"}, "No")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"((((((()()))((((((()((((((()))))))(())))", "((((((()())(((((((()))))(((())))"}, "No")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", "((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))"}, "No")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{")()()(", ")()()("}, "No")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{")))(()())))(", "()(()))()"}, "No")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"((()((", ")))))((("}, "No")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"))))", ")))))"}, "No")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"((((()((((((()))))))", ")))))"}, "No")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"())()()))))", "((((()))))((((()))))))))))))))((()())()()))(()()))()("}, "No")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"((((((())())", ")))))("}, "No")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"()))))()(((", "))()((((()((())))"}, "No")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"(((((((", "((((((("}, "No")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"()()))(", "()()))("}, "No")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"())()()(", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"(((((((", "((((()))))(()))))((())"}, "No")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"()(((", "((()("}, "No")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"((((()))))(((((())))))))))))))((())", "((()((()))()()()()("}, "No")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{")()()", "((((((())))"}, "No")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"()(((", ")((((()"}, "No")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"()((()))(", "((((()())()(((((("}, "No")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"((((())))))))", "((((()))))(()))(()())))())))))))()(()))())))((())"}, "No")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"()))))()(((", ")))(((())))()))("}, "No")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"()))()())))))(", "(()((((((())))))))))(())()((("}, "No")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"((((()))))(())", "(()((()))))(())"}, "No")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{")))(((((()))))())(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"((((((()()))((((((()((((((()))))))(())))", "((((((()())(((((((())))((((()))))))))))(())((())))"}, "No")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"()))()())))))(", "()))(((((()))))())(((("}, "No")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"())()()))(()()))()(", "((((((()())(((((((()))))(((())))"}, "No")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"(((((()))))((((()))))))))))))))((())", "(((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"()(()))()", "(()))))"}, "No")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"()((()))(", "(((((((((((((())))"}, "No")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"()(((())))))))", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{")))))(((", ")))))((("}, "No")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"()))()())))))(", "()))()())))))("}, "No")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"((()(()(((()()((", "((()(()()(("}, "No")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"((((()))))(()))(()())))())))))))()(()))())))((())()))()())))))(", "()((("}, "No")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"()((()))(", "((((())))"}, "No")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{")()(((", "((((((((((()))))(((((())))))))))))))((())(((((()))))(())"}, "No")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"()(((((()))))((((())))))))))))))((())((", ")()((("}, "No")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{")((((()", ")((((()"}, "No")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{")()(", "()((((()))))((((()))))))))))"}, "No")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"((((((", "((((("}, "No")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"))))", "(()("}, "No")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"())()()(", "((((()((((((()))))))"}, "No")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", ")))(()())))(((((((("}, "No")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{")))(()())))(", ")))((()((()))()()()()()"}, "No")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"))(()))))((((()))))(()))(()())))())))))))()(()))())))((())()))()())))))())", "))(()))))))"}, "No")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{")))(()()))))((((((((", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", "((((((((()))))(())(((()))))))"}, "No")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"((()(", "(()))"}, "No")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"())()())())))(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"()))(((())))()))((()(()()((", ")))))"}, "No")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", ")))(()())))((((((((("}, "No")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"((", "((("}, "No")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"(()))))(", "))(((((((())))"}, "No")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"(()(((((()(((((((()))))))", "(()("}, "No")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{")))(()()))((((())((())", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{"))()(", "(()))"}, "No")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{")))))", "(()("}, "No")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{")()())()())))(((()())))(((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"((((()()))((((((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"((((())))))))", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"()(((", "((((())))))))))((()(((((()((((((()))))))())"}, "No")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"((((((())))", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"()()))", "()()))("}, "No")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"((((((())))", "))"}, "No")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"((((((()())(((((((())))((((()))))))))))(())((())))", "((((()))))((((()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"())()()(", "((((()(((((((()))))))"}, "No")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"))))", "((()(("}, "Yes")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{")))())))))()((()((((()", ")((((()"}, "No")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"((((()()))((((((", "((((()))))((((())))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"(()((((((())))))))))(())()(((", "())()()("}, "No")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"(())))", "(())))"}, "No")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{")()()(", ")))))"}, "No")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"())))()())))))(", "()))()())))))("}, "No")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"((((((((()))()))))))", ")))(()())))(((((((("}, "No")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"()))()(", ")))))((("}, "No")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{")()((((", "((((()))))(())"}, "No")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"()((())))))))((", "(((((((()))))((((((())))))))))))))((())(((("}, "No")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"())()()))))", "))()((((()((())))"}, "No")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"()))()(", ")((((()"}, "No")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"()(((((())))", "((((()(((((((()))))))((((((())))"}, "No")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{")()()(", ")()((("}, "No")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"())()())))(((()())))", "())()())))(((()())))"}, "No")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"())()()))))", ")((((()))))(((((()())))))("}, "No")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((((()()))(((())))((((()))))))", "(()((((((())))))))))(())()((("}, "No")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"))(()))))((((()))))(()))(()())))())))))))()(()))())))((()))()))()())))))())", "))(())))))()"}, "No")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{")))(()()))))(((((((()(()()", "((((((())))"}, "No")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{"()((((((())))))))))(())(", "((((()()))(((((("}, "No")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"(()))))(", "))(()))))((((()))))(()))(()())))())))))))()(()))())))((()))()))()())))))())"}, "No")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{")(()()", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"((()(((()))()()()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"())()()))))", ")((((()))))(((((()())))("}, "No")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"((()((", ""}, "No")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{")))))))))))(((()(())", "())()())))))("}, "No")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"()(((()))(", "((((()())()(((((("}, "No")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"))()(((", "))()((("}, "No")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"((()(((()))()()()()())()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"()(((()))(", "(((((()())(()(((((("}, "No")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"(()(", "((((()))))(()))(()())))())))))))()(()))())))((())"}, "No")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"())()()))))", "((((()))))(((((()()()()(()))))))))))))))((())"}, "No")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"))(()))))))", "((((()(((((((()))))))((((((())))"}, "No")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"()(((((()))))((((())))))))))))))((())((", ")()(("}, "No")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"))))))(((", "))))))((("}, "No")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"())()()))))", ")))(()())))("}, "No")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"()()))", "(((((()))))(()))))((()))()))("}, "No")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"((((()))))(()))(()())))())))))))))(()))))))()(()))())))((())()))()())))))(", "()((("}, "No")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{")()(", "(((((()))))))))))(())())))"}, "No")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"((((()((((((())))))))", "))))"}, "No")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"((((((((()))))(()))((()())))()))))))))))((())()((((((()))))))", "((((((((()))))(()))(()())))()))))))))))((())()((((((())(())))))))"}, "No")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"())())()))))", "())()()))))"}, "No")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"((((((()()))(((())))", "((((((()))()"}, "No")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"()(((", ")(()((()"}, "No")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"((((()))))(())", "(()((())()))(())"}, "Yes")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"()", "(((()))))(()()))())"}, "No")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"((()(", ")))))"}, "No")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((((()()))(((())))((((()))))))", "(((((()))))))))))(())())))"}, "No")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"())()()))))", ")))))"}, "No")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"())()())))))(()(((", "()((("}, "No")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"(((())))", "(()((())()))(())"}, "Yes")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"((()(((()))()()()()(", "(()(((((()())(()(((((())"}, "No")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{")()(", "((((()))))(()))"}, "No")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"((((((", "()))(()()))))(((((((()(()())"}, "No")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"()))()()(", ")))(()()))("}, "No")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"(()((", "(()(((((()((((((()))))))"}, "No")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{")()", ")))))((("}, "No")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"((((()))))(((((())))))))))))))((())", "((()((()))()))(((((()))))())((((()()("}, "No")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"((((((((()))))(()))(()())))()))))))))))((())()((((((()))))))", "(((()()))"}, "No")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"((()()()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{")))(()()))))))((()((()))()()()()()(", "()(()))()"}, "No")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"()(((", "(()("}, "No")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{")))))", "()((()))(()))(((())))()))((()(()()(("}, "No")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"))((((((((()))))(()))((()())))()))))))))))((())()((((((())))))))))", "))((((((((()))))(()))((()())))()))))))))))((())()((((((())))))))))"}, "No")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"((((()))))))))((()((()))()()()()()))", "((((()))))(()))(()())))())))))))()(()))())))((())"}, "No")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"((", "(()("}, "No")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"())()))()())))))()()())))))(", "))))"}, "No")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"((((((((((()))))(((((())))))))))))))((())(((((()))))(())", "((()(("}, "No")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"((((()()))((((((", "((((((((()))))(()))(()())))()))))))))))((())()((((((())(())))))))"}, "No")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"()(((", ")(()(((()"}, "No")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"((((((())))", "))))))(())(()())))("}, "No")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"(()))))(", ")))((((())))))))))(()))"}, "No")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"))(()))))))", "((((()(((((((())))()))((((((())))(((()))))(()()))())"}, "No")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{")(((((", ")()(((("}, "No")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{")()()))())))))()((()((((())(", ")()((("}, "No")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{")((((()))))(((((()())))))(", ")(((()()"}, "No")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"()((((((((()))())))))))))))", "())()()))))"}, "No")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"((()(", "(()()()()("}, "No")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{")(()()", "((("}, "No")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{")))))((((", ")))))(((("}, "No")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"()((())))(", "()((()))("}, "No")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"()", ""}, "Yes")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"(", "))"}, "No")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"))", ")"}, "No")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"()(", ")("}, "No")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"()", "((((((())))"}, "No")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{")()()(", "((()))"}, "No")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"()(()))()", "()(()))()"}, "No")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{")(())()()(()()", ")(()()"}, "No")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{")))))(((", "(()("}, "No")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"(((())))", "())"}, "No")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"()((())))", "()))"}, "No")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"()(()))()", ")))))((("}, "No")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"(()(", "(()("}, "No")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"()((())))", "(()))"}, "No")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"((", "(()))"}, "No")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"((((((((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"(()(", "))))))((()))"}, "No")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"(())())()()(()(()((()))))(", "(())())()()(()()("}, "No")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"))()))(((", "(()("}, "No")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"(()))", "(("}, "No")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{")()()(", "(()("}, "No")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"((((((((", "(((())))"}, "No")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"((()))", "(()))"}, "No")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"(((", "(()))"}, "No")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"()(()))()(((((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"(())())()()(()()(", "()((())))"}, "No")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"(((()(((((((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"()))", "(((())))"}, "No")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"(()))", "(()("}, "No")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"(())())()()()(()))()(()()(", "()((())))"}, "No")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"))()))(((", "(("}, "No")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{")()()(", "(((())))"}, "No")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"((()(", "))()))()()())"}, "No")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"(()(", "))))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"(", ")(()()("}, "No")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"()))(((", "(((())))"}, "No")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"((())))))(", "))()))()()())"}, "No")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"(", "()(()))("}, "No")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"((())))))(", "()(()))()"}, "No")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"()(()))(", "(()("}, "No")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{")(()()", "(()()()((((((("}, "No")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"(((())))", "()())(()()((()))("}, "No")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"(((())))", "(()("}, "No")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{")(()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"(((()))", "()(())("}, "No")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"()))))(((", "(()("}, "No")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"()(()))(()", "()(()))()"}, "No")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{")))))(((", "(()))"}, "No")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{")()()(", "(((()()))"}, "No")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{")()()((", "(()("}, "No")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"((())))))(", "(((())))"}, "No")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []string{"(()))", ")(()()("}, "No")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []string{"((((((((", "))))"}, "No")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []string{"(((()((((((()(()))()", "()(()))()"}, "No")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"()(()))()(((((", "()(())))))))()"}, "No")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []string{"((((((((", "((()))"}, "No")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []string{"(((()()()((((((((((((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"((((((((", "((((()))"}, "No")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []string{"()(()))(", "((()("}, "No")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []string{"(", "(()))"}, "Yes")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []string{"((())))))(", "()(())"}, "No")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []string{"(()()()(((((((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []string{"((())))))(", "()(()))()((((("}, "No")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []string{"(((((((", "((((())))))())"}, "No")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []string{"(()))", "(()))"}, "No")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []string{"(()))", "((((((())))"}, "No")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []string{"((()(", "))()))()()()))()))((()"}, "No")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []string{"))()))(((", "((("}, "No")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []string{")(()()", "((()()()((((((("}, "No")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []string{"()))(((", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []string{"(()()()(((((((", "))()))()()()))()))(((((()()))()"}, "No")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []string{")(()()", "))()))()()()()(()())"}, "No")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []string{"(((()()()((((((((((((", "((()("}, "No")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []string{"(((()()))", "()(()))()"}, "Yes")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []string{"(((", "(((((())))))())"}, "No")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []string{"((", "(()"}, "No")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []string{"((()())))", "()())(()()((()))("}, "No")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []string{"((()(((", "(()((("}, "No")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []string{"(()((()()()((((((())", "(()))"}, "No")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []string{"((()", "()(())("}, "No")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []string{"((())())))", "(()))"}, "No")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []string{"((()))", ")(()()("}, "No")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []string{")(()()", "))))"}, "No")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"())((((())))()(", ")))))("}, "No")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []string{"(((())))(()))()(((((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []string{"((((((())))", "(()("}, "No")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []string{"(((()))", "()())(()()((()))("}, "No")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []string{"((((((())))", "()"}, "No")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []string{"(((()()(())()))", "(((()()))"}, "No")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []string{"((()(", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []string{"(", "()(()()"}, "No")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []string{")(()(()))(()()", ")(()()"}, "No")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []string{")()()", ")(()()"}, "No")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []string{"((()", "((((()())))(())("}, "No")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []string{"(((((((())))", "(()("}, "No")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []string{"(((()()(())()))", "(()))"}, "Yes")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []string{"()((())))", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []string{"((()((", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []string{"()(())))))))(()", "()(()))()"}, "No")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []string{"((((((((", "((((((("}, "No")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []string{"()(((", "((((())))))))"}, "Yes")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []string{")(()()()))(((", "(()()()((((((("}, "No")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []string{"()(())(()", "()(())))))))(()"}, "No")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{")()()(", "((((((((("}, "No")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []string{"(((()", "((((()())))(())("}, "No")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []string{"()(()())))", "()())(()()((()))("}, "No")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []string{"(()", "()(()))()"}, "Yes")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []string{")()()", ")((())())()()(()()(()()"}, "No")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"((()((", "(()()()((((())))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []string{"", "()(()))("}, "No")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []string{"(((((((", ")(()()"}, "No")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []string{"(()))", "(((((((())))"}, "No")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []string{"(()(", ")(()()()((((((("}, "No")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []string{"(())())()()()(()))()(()()(", "((()(()))())"}, "No")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []string{"((()(", "))()))()())())"}, "No")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []string{"(((())))(()))()(((((", "()(())))()"}, "No")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []string{"((()(()))())", "((()(()))())"}, "Yes")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []string{"(()()))))(((", "(()("}, "No")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []string{")(()())(", ")(()()("}, "No")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []string{"(((()()(())()))", "(((()()(())()))"}, "No")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []string{"(())())()()(()(()((()))))(", "(())((()((()()()((((((())))()()(()()("}, "No")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"))))))(()))(()))", "))))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []string{")(()())(", ")("}, "No")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []string{"(((())))(()))()(((((", "(((())))(()))()((((("}, "No")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []string{"(((()()(())()))", "))))"}, "No")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []string{"))()))(((", ")))))("}, "No")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []string{"(((()()(())()))", "))"}, "No")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{")()(()", ")()()"}, "No")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []string{"((()()()(((((((", "(()))"}, "No")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []string{"(((()(())))))))(()()((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []string{"()(()()(()", "()(())))))))(()"}, "No")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []string{"(((()()(())()))", "((((((((())))()))"}, "No")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []string{"))()))()()()))()))))((()", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []string{"()(()))()(((((", "()(()))()((((("}, "No")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []string{")(()()((()()()((((((((", ")(()()("}, "No")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []string{"((()())))", "()())(()()(()()))("}, "No")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []string{"()((())))", "()(()())))"}, "No")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"((((((((())))))())((((", "((((()))"}, "No")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{")(()(()))(()()", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []string{"(((()))", "(((())))"}, "No")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []string{")))))(((", "(())"}, "No")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []string{"(())())()()(()()(", "()))))((("}, "No")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []string{"())((((())))()(", ")(()((()()()((((((())())))((())"}, "No")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []string{"((((((())))", "(()"}, "No")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []string{"(()()()((((())))))(()))(()))", ")()()("}, "No")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []string{"(((((((", "(((()((((((("}, "No")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []string{"()(())(()", "()(())(()"}, "No")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []string{")(()()((()()()((((((((", "((()((("}, "No")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []string{")())()", ")((())())()()(()()(()()"}, "No")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []string{"((((((())))", "((()((((()("}, "No")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []string{"((((((())))", "))()))()()()))()))(((((()()))()"}, "No")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []string{"()(())))()", "(()))"}, "No")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []string{"()())(()()((()))(", "()())(()()((()))("}, "No")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []string{"(())()", "(()))"}, "No")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []string{")(()()", "()(())())()"}, "No")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []string{"()(())))()", "(((()()(())()))"}, "No")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []string{"((", "(())))"}, "Yes")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []string{")((())())()()(()(()((()))))(()())(", ")("}, "No")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []string{"((()((", "((()(("}, "No")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []string{")(())()", "()(())())()"}, "No")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []string{"(((()(())))))))(()()((", "((((())))))())"}, "No")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []string{"(()()))))(((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []string{")((())())()()(()()(()()", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []string{"((((((((", "(((("}, "No")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []string{")()((", "(()("}, "No")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []string{"(())())()()()(()))()(()()(", "("}, "No")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []string{"())((((())))()(", "())((((())))()("}, "No")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []string{"(()()))))(((", "(()()))))((("}, "No")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []string{"()(", "((()"}, "No")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []string{"(((())))", "(())("}, "No")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []string{"()))(((", "()(())("}, "No")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []string{"(())())()()(()(()((()))))(", "(())()(()((()()()((((((())))()()(()()("}, "No")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []string{")((())())()()(()()(()()", "()(())("}, "No")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []string{"))()))()()()))())))((()", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []string{"(()(", "()(("}, "No")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []string{"(()()))))(((", "()(()))("}, "No")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []string{"(((()()))", "(())))"}, "No")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []string{"((((((((", "("}, "No")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []string{"()))(((", "()))((("}, "No")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []string{")))))(", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []string{"((()())))", "((()())))"}, "No")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []string{"()(())(", "())((((())))()("}, "No")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []string{")(()())(", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []string{")()()", ")(()(())))))))()()"}, "No")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []string{"((())())))", "()(()())))"}, "No")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []string{"(((())))(()))()(((((", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []string{"(((((", "))))"}, "No")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []string{"(())())()()(()(()((()))))(", "))"}, "No")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []string{")(()()(", ")(()()("}, "No")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []string{"()()(())))", "()((())))"}, "No")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []string{"(())())(((((((((", "()((())))"}, "No")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []string{"(()())))))(((", "()(()))("}, "No")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []string{"(())())()()()(()))()(()()(", "(()))())"}, "No")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []string{"(()(", ")))((()))"}, "No")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []string{")(()(()))(()()", "((((((((())))))())(((("}, "No")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []string{")()()", ")(()(())))))))()())"}, "No")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []string{"(((()(", "))()))()()()))()))((()"}, "No")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []string{"(())))", "((((())))))())"}, "No")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []string{"()(())(()", "()(()))("}, "No")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []string{"(())(())())()()(()()(", "()(()))()"}, "No")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []string{"(((((", "))()))()()()))()))((()"}, "No")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []string{"(()()()((((())))))(()))(()))", "(((((((())))"}, "No")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []string{")(", "(()("}, "No")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{")))()))()()()))()))))((()", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"()))))(((", "(())))"}, "No")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"))()))()()()))()))((()", "()((())))"}, "No")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"((())))))(", "(()()()((((())))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{")(())()()(()()", "((()("}, "No")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{"()()())))))))(()", "()(())))))))(()"}, "No")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"(((((", "(((("}, "No")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"(()(", "))()))()()()()(()())"}, "No")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []string{"))()))(((", ")))))((("}, "No")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []string{"((((", "))()))()())())"}, "No")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []string{"(()((()()()((((((())", "(())))"}, "No")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []string{")(()(())((((())))()()(", "(()))"}, "No")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []string{"(((()()(())()))", "(()))()))()()()))()))))((()(()()(())()))"}, "No")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"()())(()()((()))(", "(((())))"}, "No")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []string{"(((()()))", "((((())))))))"}, "No")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []string{")(()()(", ")(()()(())()("}, "No")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []string{"))())()(())(((", ")))))("}, "No")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []string{"(((((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []string{")(()(()))(()()", "()))((("}, "No")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []string{"((((((((", "()((())))"}, "No")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []string{"(((())))", "()))((("}, "No")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []string{"(()(", ")))((()))((())))))("}, "No")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []string{")()()(", "(())(())()("}, "No")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []string{"(())())()()()(()))()(())()(", "("}, "No")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []string{"((", "((((((((("}, "No")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []string{"(()(((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []string{")(())()", ")))))((("}, "No")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []string{"()()(", "())((((())))()("}, "No")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []string{"(((()())", "())((((())))()("}, "No")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []string{"()())(()(()((()))(", "()(()())))"}, "No")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []string{"(()()()(((((((", "))))))(()))(()))"}, "Yes")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []string{"((((((())))", "()()(())))((()((((()("}, "No")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []string{")()()(", "(()))()("}, "No")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []string{"))()))()()()))())))((()", "())()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []string{"(((()))", "()()(()()()(((((((())("}, "No")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []string{")(()(()))(()()", "()))((((())()"}, "No")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []string{"(()(())(()(((((())))", "(()("}, "No")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []string{"((((()())))(())(", "()(()))()"}, "No")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []string{"((()(((", "((((()())))(())("}, "No")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []string{"()((())))", "))))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []string{"(()()()((((())))))(()))(()))", "((((((())))"}, "No")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []string{"((())))))", "()(()))()((((("}, "No")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []string{"((()())))", "))()))()()()))())))((()"}, "No")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []string{")()()", ")((())())()()(()()(()(()"}, "No")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []string{"(((()(((((((", "(((()((((((("}, "No")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []string{"))(()()((()()()((((((((", "()(()))()"}, "No")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []string{"(()))", "()(()()("}, "No")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []string{"(()))", ")()(()(())))))))()())()()("}, "No")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []string{"))()))()()())", "))()))()()())"}, "No")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []string{")(()())(", ")(()()(((()((((((("}, "No")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []string{"(()()()((((())))))(()))(()))", "(()()()((((())))))(()))(()))"}, "No")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []string{"((", "(((("}, "No")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []string{"((((", "(((()()))"}, "No")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []string{")(()(())))))))()()", "()))((("}, "No")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"(()))", "(())("}, "Yes")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []string{"()(()))()(((((", "(())))"}, "No")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
}
