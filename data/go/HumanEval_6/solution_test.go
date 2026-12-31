package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, parenString string, expected []int) {
	t.Helper()
	result := ParseNestedParens(parenString)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: ParseNestedParens(%q) = %v, expected %v", c, parenString, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "(()()) ((())) () ((())()())", []int{2, 3, 1, 3})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "() (()) ((())) (((())))", []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "(()(())((())))", []int{4})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "", []int{})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "((()))", []int{3})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "(())(()())", []int{2})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "(())(()(()))((()()))", []int{3})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "(()()(((())))(()(())))()", []int{5})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "()((()))", []int{3})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "(())", []int{2})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "()()()", []int{1})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "()(())", []int{2})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "(((())(()(()))((()()))))(()(()))((()()))", []int{5})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", []int{8})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "((()(())(()(()))((()()))))", []int{5})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", []int{7})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "((()()(((())))(()(())))())((()()))", []int{6})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", []int{9})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", []int{7})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "((()(())((()(()))((()())))))", []int{6})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", []int{11})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", []int{10})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "()()()()()()", []int{1})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "((((((()))(()()((()))))(()))))", []int{8})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "(((())))", []int{4})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "((()())()())", []int{3})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "()()()()()", []int{1})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "((((())()))()(()))(())", []int{5})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "((())()()()((((())(())))))", []int{6})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", []int{10})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "((((())())))(())(())", []int{5})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "()(((())))", []int{4})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "(((((((())))))))", []int{8})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "(((((()(((()))))(()))()()())(())))()(())(())", []int{9})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "((())())()()", []int{3})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "((())()()((((())(())))))", []int{6})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "(()(())()())", []int{3})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "((((())(())))()()())((()))(())", []int{5})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "((()))()()()", []int{3})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "((((())())))(())", []int{5})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "(((((((((((((((())))))))))))))))", []int{16})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "((((((((((((())()()()))()))))(()))(())))))", []int{13})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "(((((((())((((())(())))))))())))()", []int{11})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "((((())((())))()(())))", []int{6})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "((((((((((()))))))((()))()))))", []int{11})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "(()(())())", []int{3})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "()", []int{1})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", []int{22})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "((((((((()(()))))))(((()))()))))", []int{10})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "((((((((((((((()))))))((()))()))))))))", []int{15})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", []int{17})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", []int{19})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "((((())((()))())(())))", []int{6})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "((())()())", []int{3})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "()()()()()((((((((((()))))))((()))()))))()", []int{11})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "((((((((((())))))((()))))(()))))", []int{11})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", []int{22})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", []int{12})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", []int{12})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "((((((()))(()()((())))))))", []int{8})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "(((((((()))))(()))))", []int{8})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "()()()()", []int{1})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", []int{14})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", []int{14})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", []int{16})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "((((((((()(())))()))(((())))()))))", []int{10})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "((((((((((()))))))((()))())))((())()()))", []int{11})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", []int{18})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", []int{20})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
}
