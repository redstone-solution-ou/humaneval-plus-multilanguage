package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := GetMaxTriples(n)
	if result != expected {
		t.Fatalf("case %d: GetMaxTriples(%d) = %d, expected %d", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 5, 1)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 6, 4)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 10, 36)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 100, 53361)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 1, 0)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 2, 0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 3, 0)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 4, 1)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 7, 10)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 12, 60)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 15, 130)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 20, 321)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 25, 736)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 30, 1260)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 29, 1089)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 16, 175)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 19, 306)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 18, 240)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 17, 185)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 21, 399)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 26, 764)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 31, 1450)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 11, 39)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 22, 490)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 8, 11)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 27, 900)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 24, 616)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 32, 1495)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 28, 1053)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 33, 1705)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 23, 511)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 9, 21)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 14, 94)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 13, 88)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 34, 1936)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 35, 1991)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 36, 2244)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 49, 6016)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 37, 2520)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 73, 20448)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 77, 23425)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 50, 6136)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 74, 20724)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 75, 21900)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 76, 23125)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 38, 2586)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 78, 24700)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 48, 5520)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 51, 6664)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 52, 7225)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 98, 49136)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 79, 26026)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 53, 7361)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 72, 19320)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 42, 3640)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 41, 3289)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 99, 51216)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 80, 26351)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 54, 7956)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 40, 3211)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 68, 15961)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 39, 2886)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 81, 27729)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 67, 15730)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 69, 16951)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 43, 4018)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 61, 11800)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 70, 17986)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 65, 13881)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 71, 18239)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 102, 56100)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 101, 53889)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 82, 29160)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 47, 5055)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 46, 4950)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 66, 14784)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 45, 4515)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 57, 9405)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 60, 11020)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 58, 10108)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 59, 10279)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 103, 58378)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 97, 48640)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 56, 8739)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 104, 58939)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 96, 46624)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 44, 4109)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 105, 61285)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 83, 29511)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 95, 44671)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 94, 44206)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 64, 13671)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 84, 30996)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 85, 32536)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 63, 12810)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 86, 32914)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 55, 8586)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 87, 34510)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 62, 11990)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 200, 431211)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 199, 429066)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 201, 439989)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 198, 420420)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 202, 448900)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 90, 38280)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 91, 40050)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 92, 40485)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 203, 451111)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 93, 42315)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 197, 411905)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 196, 409825)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 195, 401440)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 194, 393184)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 204, 460156)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 88, 36163)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
}
