package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := Fib(n)
	if got != expected {
		t.Fatalf("case %d: Fib(%d) = %d, expected %d", c, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 10, 55)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1, 1)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 8, 21)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 11, 89)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 12, 144)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 0, 0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 0, 0)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 1, 1)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 16, 987)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 2, 1)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 17, 1597)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 15, 610)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 14, 377)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 63, 6557470319842)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 64, 10610209857723)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 13, 233)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 3, 2)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 71, 308061521170129)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 72, 498454011879264)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 70, 190392490709135)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 35, 9227465)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 62, 4052739537881)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 69, 117669030460994)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 36, 14930352)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 34, 5702887)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 61, 2504730781961)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 67, 44945570212853)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 4, 3)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 5, 5)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 66, 27777890035288)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 65, 17167680177565)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 74, 1304969544928657)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 73, 806515533049393)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 75, 2111485077978050)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 44, 701408733)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 28, 317811)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 18, 2584)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 6, 8)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 45, 1134903170)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 68, 72723460248141)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 29, 514229)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 7, 13)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 27, 196418)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 86, 420196140727489673)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 60, 1548008755920)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
}
