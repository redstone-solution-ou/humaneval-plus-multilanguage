package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := CarRaceCollision(n)
	if got != expected {
		t.Fatalf("case %d: CarRaceCollision(%d) = %d, expected %d", c, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 2, 4)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 3, 9)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 4, 16)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 8, 64)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 10, 100)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 5, 25)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 6, 36)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 12, 144)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 15, 225)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 20, 400)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 1, 1)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 25, 625)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 7, 49)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 100, 10000)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 500, 250000)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 24, 576)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 101, 10201)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 14, 196)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 99, 9801)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 23, 529)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 19, 361)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 47, 2209)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 48, 2304)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 46, 2116)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 26, 676)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 499, 249001)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 27, 729)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 98, 9604)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 28, 784)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 18, 324)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 45, 2025)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 498, 248004)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 13, 169)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 102, 10404)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 11, 121)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 17, 289)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 501, 251001)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 68, 4624)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 21, 441)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 30, 900)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 10000, 100000000)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 987654, 975460423716)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 1000, 1000000)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 1002, 1004004)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 97, 9409)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 9999, 99980001)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 987653, 975458448409)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 22, 484)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 29, 841)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 10001, 100020001)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 16, 256)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 31, 961)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 9998, 99960004)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 89, 7921)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 44, 1936)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 9997, 99940009)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 1003, 1006009)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 83, 6889)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 43, 1849)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 84, 7056)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 100000, 10000000000)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 1000000000, 1000000000000000000)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 59, 3481)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 58, 3364)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 999, 998001)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 987652, 975456473104)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 998, 996004)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 57, 3249)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 997, 994009)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 996, 992016)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 56, 3136)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 9, 81)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 55, 3025)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 92, 8464)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 50, 2500)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 42, 1764)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 54, 2916)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 53, 2809)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 87, 7569)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
}
