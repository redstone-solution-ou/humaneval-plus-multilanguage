package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := PrimeFib(n)
	if result != expected {
		t.Fatalf("case %d: PrimeFib(%d) = %d, expected %d", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 1, 2)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 2, 3)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 3, 5)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 4, 13)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 5, 89)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 6, 233)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 7, 1597)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 8, 28657)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 9, 514229)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 10, 433494437)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 11, 2971215073)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 12, 99194853094755497)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
}
