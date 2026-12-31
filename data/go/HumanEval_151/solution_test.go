package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, numbers []any, expected int) {
	t.Helper()
	result := DoubleTheDifference(numbers)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []any{}, 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []any{int(5), int(4)}, 25)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []any{float64(0.1), float64(0.2), float64(0.3)}, 0)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []any{int(-10), int(-20), int(-30)}, 0)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []any{int(-1), int(-2), int(8)}, 0)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []any{float64(0.2), int(3), int(5)}, 34)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []any{int(-99), int(-97), int(-95), int(-93), int(-91), int(-89), int(-87), int(-85), int(-83), int(-81), int(-79), int(-77), int(-75), int(-73), int(-71), int(-69), int(-67), int(-65), int(-63), int(-61), int(-59), int(-57), int(-55), int(-53), int(-51), int(-49), int(-47), int(-45), int(-43), int(-41), int(-39), int(-37), int(-35), int(-33), int(-31), int(-29), int(-27), int(-25), int(-23), int(-21), int(-19), int(-17), int(-15), int(-13), int(-11), int(-9), int(-7), int(-5), int(-3), int(-1), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(21), int(23), int(25), int(27), int(29), int(31), int(33), int(35), int(37), int(39), int(41), int(43), int(45), int(47), int(49), int(51), int(53), int(55), int(57), int(59), int(61), int(63), int(65), int(67), int(69), int(71), int(73), int(75), int(77), int(79), int(81), int(83), int(85), int(87), int(89), int(91), int(93), int(95), int(97), int(99)}, 166650)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []any{int(3), int(5), int(7)}, 83)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []any{int(2), int(4), int(6)}, 0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []any{int(1), int(2), int(3), int(4), int(5), int(6)}, 35)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []any{int(-5), int(7), int(9)}, 130)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []any{float64(1.0), float64(3.5), float64(-4.6)}, 0)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []any{int(1), int(3), int(5)}, 35)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(-6), int(-7)}, 35)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []any{int(2), float64(2.5), int(3), float64(3.5), int(4), float64(4.5), int(5)}, 34)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []any{int(5), int(7), int(9), int(-10), int(-12)}, 155)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []any{int(2), int(4), int(6), int(8)}, 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []any{float64(1.0), float64(-4.6)}, 0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []any{int(1), int(2), int(3), int(5), int(5), int(6)}, 60)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []any{int(2), float64(2.5), int(3), float64(3.5), float64(4.5), int(5)}, 34)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []any{int(2), int(4), int(5), int(8)}, 25)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []any{int(1), int(3), int(1), int(5)}, 36)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []any{int(-12), int(7), int(9)}, 130)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []any{int(2), int(4)}, 0)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []any{int(2), int(4), int(5), int(7), int(8)}, 74)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []any{int(3), int(5)}, 34)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []any{int(0), int(3), int(1), int(5)}, 35)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []any{int(-10), int(2)}, 0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []any{int(2), int(-10), int(2)}, 0)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(-6), int(-8), int(4), int(0)}, 35)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []any{int(2), float64(2.5), int(3), float64(3.5), float64(4.5), int(5), float64(2.5)}, 34)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []any{int(-10), int(5)}, 25)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []any{float64(0.6024368436456773), float64(-4.6)}, 0)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []any{int(1), int(5)}, 26)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []any{int(2), int(4), int(5), int(1), int(7), int(8)}, 75)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []any{int(3), int(5), int(3), int(7)}, 92)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []any{int(3), int(5), int(7), int(3)}, 92)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []any{int(2), int(6), int(8)}, 0)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []any{int(2), int(-5), float64(2.5), int(3), float64(3.5), float64(4.5), int(-7)}, 9)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []any{int(2)}, 0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []any{int(2), int(-5), int(3), float64(3.5), float64(4.5), int(-7)}, 9)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []any{int(1), int(2), int(3), int(5), int(5), int(6), int(5)}, 85)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []any{int(1), int(-10), int(9)}, 82)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []any{int(2), int(3), int(4), int(5), int(6)}, 34)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []any{int(5), int(7), int(7), int(9), int(-10), int(-12), int(-12)}, 204)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []any{int(2), int(-5), float64(2.5), int(3), float64(3.5), float64(4.5), int(-6), float64(3.5)}, 9)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []any{int(2), int(5), int(4), int(6), int(6)}, 25)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []any{int(3), int(5), int(3), int(7), int(7)}, 141)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []any{int(2), int(6), int(8), int(8)}, 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []any{int(7), int(6), int(8), int(8), int(8)}, 49)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []any{int(2), int(-5), int(5), int(6), int(3), float64(3.5), float64(4.5), int(5), int(-7)}, 59)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []any{float64(-4.6), float64(-4.6)}, 0)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []any{int(2), int(6), int(8), int(2), int(6)}, 0)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []any{int(1), int(2), int(3), int(2), int(5), int(5), int(7)}, 109)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []any{int(0), int(3), int(1), int(5), int(5)}, 60)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []any{float64(-4.6)}, 0)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []any{int(2), int(5), int(8), int(7), int(8)}, 74)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []any{int(-5), int(3)}, 9)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []any{int(0), int(2), int(1), int(5), int(5), int(0)}, 51)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []any{int(2), int(-5), float64(2.5), int(3), float64(3.5), float64(4.5), float64(3.5)}, 9)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []any{int(2), int(4), int(5), int(7), int(7), int(8)}, 123)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(-6), int(4), int(0)}, 35)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []any{int(3), int(5), int(7), int(3), int(3)}, 101)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []any{int(5), int(4), int(6), int(6)}, 25)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []any{int(2), float64(2.5), int(3), float64(3.239486827292248), float64(3.5), int(4), float64(4.5), int(5), float64(2.5)}, 34)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []any{int(3), int(5), int(7), int(5)}, 108)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []any{int(5), int(4), int(6)}, 25)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []any{float64(-0.08450530644125998), float64(-4.6)}, 0)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []any{int(1), int(2), int(3), int(5), int(5), int(6), int(5), int(3)}, 94)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []any{int(7), int(9)}, 130)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []any{int(2), int(-5), float64(1.4396458367146585), int(3), float64(3.5), float64(4.5), int(-6), float64(3.5)}, 9)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []any{int(2), int(4), int(5), int(5), int(1), int(7), int(2)}, 100)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []any{int(0), int(3), int(1), int(5), int(1)}, 36)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []any{int(2), int(4), int(3), int(5), int(7), int(8)}, 83)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []any{int(4), int(5), int(1), int(7), int(8)}, 75)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []any{int(2), int(-5), int(5), int(6), int(3), float64(3.5), float64(4.5), int(-7), int(-7), int(-5)}, 34)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []any{int(0), int(3), int(1), int(5), int(5), int(5)}, 85)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []any{int(1), int(2), int(3), int(5), int(4), int(6)}, 35)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []any{int(3), int(3), int(5), int(7)}, 92)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []any{int(9), int(2), int(4), int(5), int(1), int(7), int(8)}, 156)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []any{int(6), int(7), int(7), int(9), int(-10), int(-12), int(-12), int(-7), int(9)}, 260)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []any{int(2), int(1), int(2), int(3), int(5), int(5), int(6)}, 60)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []any{int(5), int(7), int(7), int(9), int(-12), int(-12)}, 204)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []any{int(2), float64(2.5), int(3), int(5), float64(3.5), int(4), float64(4.5), int(5), float64(3.5)}, 59)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []any{int(2), int(4), int(4), int(7), int(8)}, 49)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(-6), int(-7), int(1)}, 36)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []any{int(0), int(3), int(1), int(5), int(5), int(5), int(5)}, 110)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []any{int(4), int(4), int(7), int(8)}, 49)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []any{int(5), int(2), int(7), int(9), int(-12)}, 155)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []any{int(2), int(6), int(3), float64(3.5), float64(4.5), int(-7), int(-7), int(-5), int(6)}, 9)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []any{int(1), int(2), int(3), int(5), int(4), int(5), int(6)}, 60)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []any{float64(3.239486827292248), int(2), int(-5), float64(2.5), int(5), float64(3.5), float64(4.5), float64(3.5)}, 25)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []any{int(2), int(1), int(2), int(3), int(5), int(5), int(1)}, 61)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []any{int(2), int(1), int(3), int(1), int(5), int(1)}, 37)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []any{int(1), int(2), int(5), int(4), int(5), int(6)}, 51)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []any{int(2), int(8), int(8), int(8)}, 0)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []any{int(3), int(7)}, 58)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(-6), int(-8), int(5), int(4), int(0)}, 60)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []any{int(2), int(-11)}, 0)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []any{int(0), int(1), int(2), int(3), int(4), int(5), int(4), int(0)}, 35)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []any{int(0), int(2), int(5), int(5), int(0)}, 50)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []any{int(2), int(4), int(5), int(7), int(7), int(8), int(2)}, 123)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []any{int(2), float64(2.5), float64(3.5), float64(4.5), float64(-0.08450530644125998), int(3), int(5)}, 34)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []any{int(1), int(2), int(3), int(5), int(4), int(5), int(6), int(4)}, 60)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []any{int(3), int(5), int(7), int(3), int(3), int(3)}, 110)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []any{int(3), int(3), int(1), int(7), int(1)}, 69)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []any{float64(1.25), float64(2.5), float64(3.75), float64(-5.5)}, 0)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19)}, 1330)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []any{int(12), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19)}, 1330)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), float64(7.5), int(18), float64(19.2), int(-20), int(21), float64(22.5), float64(22.5)}, 860)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28)}, 1035)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []any{int(12), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(11)}, 1451)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(0)}, 25)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(2), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(-23.8)}, 674)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []any{int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []any{float64(10.7), float64(-15.2), int(17), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(2.5)}, 290)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []any{int(12), int(3), int(5), int(0), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1554)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []any{int(1), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19)}, 1330)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(-3.7), float64(4.98), float64(-5.6), int(-11), float64(-3.7)}, 290)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(8.3)}, 0)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), int(-14), float64(7.8), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(25), int(0)}, 914)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5), float64(2.5)}, 1060)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(25), float64(-15.3), int(0)}, 914)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(2.5), float64(-3.7), float64(2.5)}, 290)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []any{float64(0.6362946504056242), int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(2), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []any{int(12), int(3), int(5), int(0), int(7), int(3), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1563)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0)}, 1554)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(4.98), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []any{int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19)}, 1330)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []any{int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7), float64(10.836770442711284)}, 50)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-5), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(-23.8)}, 674)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []any{int(17), float64(10.7), float64(12.5), float64(-15.2), int(17), int(25), int(0)}, 1203)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []any{int(12), int(3), int(5), int(0), int(7), int(3), int(9), int(11), int(13), int(15), int(17), int(19), int(20), int(15)}, 1563)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []any{float64(10.7), float64(12.5), float64(-15.2), int(25), int(0)}, 625)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []any{int(12), int(10), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19)}, 1329)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 25)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []any{int(1), int(3), int(0), int(17), int(5), int(12), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19)}, 1619)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []any{int(2), int(0), int(0), int(0), int(-1), int(-2), int(-4), int(5), int(6), float64(7.5), float64(8.3), float64(8.3)}, 25)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []any{int(1), float64(2.648235404448685), int(-2), float64(2.5), int(-20), int(2), float64(0.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 25)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []any{int(0), int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19)}, 1330)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-9), int(1)}, 92)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(7.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5), int(-7)}, 1301)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(3.578420498601563), float64(-15.3), int(-16), int(19), float64(20.2), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []any{int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9), float64(0.5)}, 50)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []any{float64(10.7), float64(-15.882233515109174), int(17), int(2), int(2), int(0), int(2)}, 289)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(2)}, 91)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []any{int(0), int(1), int(0), int(-2), int(8), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 26)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(2.5), int(-13)}, 290)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []any{int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19), int(9)}, 1411)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []any{int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []any{int(1), int(-3), float64(2.5), int(-5), float64(9.9), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []any{float64(2.5), float64(3.7), int(-5), float64(10.836770442711284), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5), float64(2.5)}, 1060)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []any{int(1), int(3), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(2)}, 91)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(0), int(0)}, 25)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 986)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []any{int(1), float64(2.648235404448685), int(-2), float64(2.5), int(-20), int(2), float64(0.5), float64(9.9)}, 1)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28)}, 1035)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []any{int(12), int(10), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(19)}, 1040)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5)}, 25)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []any{int(1), int(-15), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9), float64(0.5), int(7)}, 99)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), float64(20.2)}, 1060)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(17.92945384873627), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 410)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []any{int(12), int(3), int(5), int(0), int(16), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1554)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), int(6), float64(7.5), int(-4)}, 25)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), int(-13), float64(7.5), float64(8.3), int(0), int(-3)}, 25)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []any{int(0), int(1), int(0), int(-2), int(8), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(0)}, 26)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []any{float64(1.0850617393937045), float64(1.25), float64(2.5), float64(3.75), float64(-5.5)}, 0)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), float64(7.5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21)}, 1301)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), int(-28), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 410)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []any{int(12), int(13), int(-11), int(-11), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 25)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []any{int(-12), int(3), int(5), int(14), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0)}, 1329)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []any{float64(2.5), float64(1.25), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(24), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-17), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 410)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []any{int(11), int(12), int(13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []any{int(-13), float64(10.7), float64(-15.882233515109174), int(17), int(2), int(2), int(0), int(2), int(-13)}, 289)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(18), int(19), int(0), int(17), int(15)}, 1779)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []any{int(11), int(12), int(-12), int(13), int(-11), int(-12), int(-13), float64(-3.7), float64(4.98), float64(-5.6), int(-11), float64(-3.7)}, 290)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20)}, 50)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []any{int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), int(6), float64(7.5), int(-4)}, 25)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []any{float64(2.5), float64(10.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []any{int(1), int(3), int(5), int(7), int(0), int(9), int(13), int(15), int(17), int(19), int(19)}, 1570)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-15), float64(-27.5), int(-28)}, 1035)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9), int(7)}, 99)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), int(6), float64(7.5), int(-4), int(-3)}, 25)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []any{float64(10.7), float64(12.5), float64(-10.364742151078504), int(25)}, 625)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []any{int(-21), int(3), float64(4.5), int(12), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(17.92945384873627), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), int(-14), int(-28), float64(7.8), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(0), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(3.578420498601563), float64(-15.3), int(-16), int(19), float64(20.2), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(11.361205730129923), float64(-23.8)}, 1035)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []any{int(0), int(0), int(24), int(0), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 25)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0), int(13)}, 1723)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-5), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(-23.8), int(-16)}, 674)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []any{int(0), int(0), int(0), int(-1), int(-2), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278)}, 25)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21)}, 1590)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []any{float64(2.5), float64(3.75), float64(-5.5), float64(3.75)}, 0)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []any{int(0), int(1), int(0), int(-2), int(8), int(-14), int(6), float64(7.5), float64(8.3), int(0), int(-14)}, 1)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(7)}, 1084)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(17)}, 1258)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-29), float64(8.3)}, 25)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []any{float64(2.5), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), float64(-15.3)}, 1035)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.5728382045605218), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []any{int(12), int(14), int(-12), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(4.98), int(-4), int(17), int(5), int(6), float64(7.5), float64(8.3), int(0)}, 314)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(3.578420498601563), float64(-15.3), int(-16), int(19), float64(20.2), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []any{int(12), int(13), int(-11), int(-12), int(26), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(12), int(15), int(17), int(19), int(0), int(13)}, 1554)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []any{int(12), float64(-3.7), int(14), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []any{int(-2), int(11), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1156)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), float64(10.5)}, 1060)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []any{int(2), int(7), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.4972309340547183), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(12), int(3)}, 909)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []any{float64(2.5), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), int(5)}, 1011)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), int(-13)}, 1590)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []any{int(12), int(3), int(5), int(0), int(7), int(3), int(9), int(11), int(14), int(15), int(17), int(19), int(20), int(15)}, 1394)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []any{int(11), int(12), int(13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-13), float64(-5.6), int(-11), int(12)}, 290)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []any{int(12), int(10), int(3), int(5), int(7), int(11), int(13), int(15), int(17), int(19)}, 1248)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(8.944995751091522), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(2), int(0), int(2)}, 289)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(12), float64(6.699182334173166), int(21), float64(16.5), int(12)}, 860)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(-5.6), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []any{float64(1.0850617393937045), float64(1.25), float64(2.5), float64(3.75), float64(-5.5), float64(-5.5)}, 0)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(0.5)}, 0)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(8.944995751091522), int(-4), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-28.06693171025116), int(24), int(25), float64(4.98), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21)}, 1301)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-1), float64(8.3)}, 25)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []any{int(1), int(3), int(2), int(0), int(3), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9)}, 100)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), float64(2.968032886251095), int(5)}, 1060)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []any{int(1), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(-1), int(17), int(19), int(9)}, 1411)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []any{int(12), int(10), int(5), int(7), int(17), int(9), int(11), int(13), int(15), int(19), int(9), int(10)}, 1401)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []any{int(12), int(3), int(5), int(0), int(7), int(9), int(11), int(13), int(15), int(17), int(15)}, 1193)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []any{float64(10.7), float64(-15.882233515109174), int(17), int(2), int(3), int(2), int(0), int(-21), int(2)}, 298)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []any{int(1), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19)}, 1330)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-2), float64(8.944995751091522), int(-4), int(9), int(-9), int(2), float64(6.699182334173166), int(2)}, 91)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []any{int(21), int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0), int(13)}, 2164)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 986)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []any{float64(2.5), float64(1.25), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), float64(-9.652220770073031), int(24), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []any{float64(10.7), float64(10.5), float64(-15.2), int(17), int(2), int(2), float64(-14.182301239639925), int(0)}, 289)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 410)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []any{float64(10.7), float64(-15.882233515109174), int(17), int(2), int(3), int(10), int(2), int(0), int(2)}, 298)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(7)}, 1084)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []any{float64(2.5), int(21), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-14.702223789083934), float64(-23.8), int(24), int(25), float64(-27.5), int(-28), int(-29), int(-28), int(7)}, 1525)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []any{int(1), int(-3), float64(2.5), int(-17), int(-20), float64(0.5), int(-14), float64(10.836770442711284)}, 1)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(7.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(-23.8)}, 1035)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0), int(13), int(0)}, 1723)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []any{int(0), int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18)}, 969)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(2), float64(20.2), float64(8.3), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(-23.8)}, 674)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(8.3), int(-20), int(21), float64(22.5), int(21)}, 1301)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []any{int(1), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 26)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-12), float64(-3.9536607283901284)}, 290)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []any{int(2), int(3), float64(4.5), float64(18.824471325684005), int(-16), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []any{int(12), int(3), int(5), int(0), int(7), int(9), int(11), int(14), int(15), int(17), int(19), int(20), int(15)}, 1385)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []any{int(17), float64(12.5), float64(-15.2), int(17), int(25), int(0)}, 1203)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-16)}, 1035)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), int(11), int(12), int(-13), float64(2.5), int(-15), float64(22.037906984126526), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), int(-13)}, 1590)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []any{int(12), float64(12.5), float64(-15.2), int(17), int(2), int(2), int(9), int(0)}, 370)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(19)}, 1041)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(29.075295240485364), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []any{int(-15), float64(2.5221867302663594), int(-20), float64(0.5), int(7), float64(9.9), float64(0.5), int(7), float64(0.5)}, 98)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []any{int(1), int(3), float64(11.361205730129923), int(2), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-9)}, 10)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0), int(19)}, 1915)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []any{int(1), int(3), int(2), float64(6.699182334173166), float64(0.6362946504056242), int(0), int(-3), int(-2), float64(10.976322735355664), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []any{int(7), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(17)}, 1668)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), int(11), int(12), int(-13), float64(2.5), int(-15), float64(22.037906984126526), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), int(21), int(-13)}, 1590)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24)}, 1035)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []any{int(1), int(3), float64(11.361205730129923), int(2), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-9)}, 10)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []any{int(1), int(3), int(2), int(0), int(-12), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(1)}, 92)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []any{int(12), int(14), int(-12), int(-13), float64(2.5), float64(-3.7), int(19), float64(0.5), float64(-5.6), float64(0.5)}, 361)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), float64(8.944995751091522), int(-4), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), float64(19.2), int(-20), int(21), float64(22.5), int(21)}, 1301)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(7.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(-23.8)}, 1035)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []any{int(1), int(3), int(2), int(0), int(3), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-9)}, 19)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []any{int(11), int(12), float64(22.037906984126526), int(13), int(-11), int(-12), int(-13), float64(-3.7), float64(4.98), float64(-5.6), float64(2.5), float64(-3.7), float64(2.5)}, 290)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []any{int(0), int(0), int(0), int(-1), int(-2), int(6), int(-20), int(-4), int(5), int(7), float64(10.734885794872278)}, 74)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []any{float64(2.5), float64(1.25), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), float64(-9.652220770073031), int(24), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), float64(-27.5), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []any{int(0), int(0), int(0), int(-1), int(-2), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6)}, 25)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(10.734885794872278)}, 25)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-17), int(19), float64(20.2), float64(0.6362946504056242), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 986)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []any{float64(2.5), float64(10.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), int(-11)}, 1060)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-29), float64(8.3), int(0)}, 25)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []any{int(1), int(3), float64(11.361205730129923), int(2), int(-3), int(-2), float64(8.944995751091522), int(-9)}, 10)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-28.06693171025116), int(24), int(25), float64(4.98), int(6), float64(-27.5), int(-28), int(5), int(-28)}, 1060)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(2.5), int(-13), float64(-3.7)}, 290)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []any{int(1), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(20.2)}, 986)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []any{float64(0.6362946504056242), int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7)}, 50)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24), int(19)}, 1396)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(17), int(5), int(-3), int(6), float64(7.5), float64(8.3), int(6), int(-3), int(0)}, 314)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(2.5221867302663594), int(-16), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(6)}, 699)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(17.92945384873627), float64(2.5), int(-15), float64(11.095438453845121), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(8), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-17), int(19), float64(20.2), float64(21.9), float64(10.7), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(10.5)}, 410)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-17), int(19), float64(20.2), float64(21.9), float64(10.7), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(10.5), float64(-27.5)}, 410)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []any{int(17), int(13), int(-11), int(-11), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 458)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(5), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1326)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []any{int(12), int(10), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19)}, 1104)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []any{int(7), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(-15), int(17), int(19), int(17)}, 1443)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []any{int(1), int(3), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(2), int(-9)}, 91)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []any{float64(2.5), float64(3.75), float64(-5.5), float64(3.75), float64(2.5)}, 0)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []any{float64(2.5), float64(1.25), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), float64(-10.5), int(24), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []any{int(12), int(3), int(5), int(0), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15), int(12)}, 1554)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []any{int(12), int(10), int(3), int(5), int(7), int(11), int(13), int(15), int(17), int(14), int(19)}, 1248)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.5728382045605218), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), float64(19.2), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []any{int(0), int(0), int(0), int(-1), int(-2), int(6), int(-3), int(24), int(-4), int(-20), int(6), float64(10.734885794872278), int(-20)}, 0)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []any{int(-2), int(-4), float64(3.7), int(25), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.3936190703250906), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1611)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []any{int(0), int(1), int(0), int(-2), int(7), int(-4), int(5), int(6), float64(7.5), int(0)}, 75)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []any{int(12), int(13), float64(-14.182301239639925), int(-11), int(-12), int(26), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []any{float64(10.7), float64(12.5), float64(0.5728382045605218), float64(-15.2), int(17), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-9.652220770073031), int(-28), int(-10), int(5), float64(-15.3)}, 1060)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-9), int(1), int(0)}, 92)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []any{int(1), int(3), float64(9.1), int(2), float64(6.699182334173166), int(0), int(-3), int(18), float64(4.5), float64(8.944995751091522), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []any{int(-4), float64(2.5), int(-20), float64(0.5), int(7), float64(10.836770442711284)}, 49)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), float64(-27.5), float64(9.537146380431835), int(-28), int(5), float64(20.2), float64(20.2)}, 1060)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []any{float64(10.7), float64(12.5), float64(-10.364742151078504), int(25), float64(-10.364742151078504)}, 625)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []any{int(0), int(0), int(0), int(-1), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6)}, 25)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []any{int(12), int(3), int(19), int(5), int(0), int(7), int(3), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1924)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-28.06693171025116), int(24), float64(4.98), int(6), float64(-27.5), int(-28), int(5), int(-28)}, 435)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []any{int(1), float64(11.053352437966929), int(2), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-9)}, 1)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(3.578420498601563), float64(8.3), int(0), int(0), int(-29)}, 25)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), float64(7.5), int(-4), int(-3)}, 25)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []any{float64(2.5), int(-5), int(20), int(-30), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), float64(-15.3)}, 1035)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(-28), int(5), int(6), float64(7.5), int(-1), float64(8.3)}, 25)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(7.8), int(9), int(-9), int(1), int(0)}, 92)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []any{int(16), int(1), int(3), int(5), int(7), int(9), int(11), int(15), int(17), int(17), int(1)}, 1090)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(5), int(-28), int(-29), float64(10.5)}, 1060)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []any{int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(10.734885794872278)}, 25)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), int(11), int(-13), float64(2.5), int(-1), int(-15), float64(22.037906984126526), float64(0.4972309340547183), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), int(-13)}, 1590)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(20.2)}, 1035)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []any{float64(10.7), float64(-15.882233515109174), int(17), int(2), int(3), int(10), int(2), int(0), int(2), float64(10.7)}, 298)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []any{float64(10.7), float64(12.5), float64(-15.2), int(25), int(0), float64(9.903258604989631)}, 625)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-15), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(2), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), float64(-23.8), int(-5)}, 674)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []any{int(2), float64(10.976322735355664), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5), int(8)}, 1301)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(4.98), int(-4), int(17), int(5), int(6), int(16), float64(7.5), float64(8.3), int(0)}, 314)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []any{int(1), float64(2.648235404448685), int(-2), float64(2.5), int(-20), int(2), float64(0.5), float64(9.9), int(2)}, 1)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []any{int(12), float64(-3.7), int(14), int(-12), int(-13), float64(2.5), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(18), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []any{int(0), int(0), int(26), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(-5), int(6), float64(7.5), float64(8.3), float64(7.5)}, 25)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []any{float64(2.5), float64(10.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-18), float64(7.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(-23.8)}, 1035)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), int(19)}, 1396)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24), int(19)}, 1396)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []any{int(0), int(0), int(-18), int(0), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []any{int(-2), int(-4), float64(3.7), int(25), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.3936190703250906), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-11)}, 1611)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []any{int(1), float64(1.9744036171913348), float64(2.5), int(16), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), int(-4), int(9), int(-9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), float64(7.5), int(6), float64(7.5), float64(8.3)}, 0)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []any{int(3), int(5), int(7), int(0), int(9), int(11), int(12), int(15), int(17), int(19), int(0), int(13)}, 1329)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(2.5221867302663594), int(-16), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(6), int(24), int(-5)}, 699)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []any{int(14), int(-12), int(-13), float64(2.5), float64(0.5), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []any{int(21), int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(2), int(13), int(15), int(17), int(19), int(0), int(13)}, 2164)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []any{int(1), int(3), int(2), int(0), int(3), int(-3), int(-2), int(8), float64(4.5), float64(8.944995751091522), int(9), int(-9)}, 100)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []any{int(8), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), int(6), float64(7.5), int(-4)}, 25)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(-3.7), float64(4.98), float64(-5.6), int(-11), float64(-3.7), float64(-3.7)}, 290)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []any{int(0), int(24), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-29), float64(8.3), int(0)}, 25)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []any{float64(10.7), float64(15.059792296821433), float64(0.5728382045605218), float64(-15.2), int(17), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []any{float64(10.7), float64(-15.2), int(17), int(2), int(-4), int(0)}, 289)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []any{int(1), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 26)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []any{int(12), int(3), int(6), int(0), int(16), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15), int(5)}, 1554)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(7)}, 723)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []any{int(0), int(0), int(0), int(0), int(-28), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-10), float64(8.3)}, 25)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []any{int(13), int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), int(-4), int(9), int(-9), int(2), float64(6.699182334173166)}, 260)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(-9.652220770073031), int(-20), int(21), float64(22.5), int(21), int(2)}, 1301)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), int(-4), int(9), int(-9), int(2), float64(6.699182334173166), int(2)}, 91)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []any{int(12), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19)}, 1105)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []any{int(1), int(6), int(3), int(2), int(0), int(3), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-9)}, 19)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), int(-14)}, 1060)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(19.2)}, 1590)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), int(24), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5), float64(2.5)}, 1060)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-29), int(-28), int(24), int(19), int(-28)}, 1396)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []any{int(0), int(1), int(3), int(0), int(5), int(7), int(0), int(11), int(13), int(15), int(17), int(18)}, 888)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(10), int(13), int(15), int(17), int(19), int(0), int(19), int(19)}, 2155)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []any{int(1), float64(2.648235404448685), float64(2.14036723477313), int(-2), float64(2.5), int(-20), int(2), float64(0.5), int(7)}, 50)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), int(-14)}, 1060)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []any{float64(2.5), float64(3.75), float64(-15.882233515109174)}, 0)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []any{int(0), int(1), int(0), int(-2), int(8), int(-4), int(5), int(6), float64(7.5), float64(2.648235404448685), float64(8.3)}, 26)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-28), int(18), int(-28), int(24), int(19)}, 1396)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24), int(19), int(24)}, 1396)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(6), float64(7.5), float64(8.3), int(0), int(-1)}, 0)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.5728382045605218), int(12), int(-13), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-5.6), int(-29), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(-23.8)}, 1035)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []any{int(21), int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(2), int(13), int(17), int(19), int(0), int(13)}, 1939)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []any{int(5), float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), float64(-23.973108943994585), int(19), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-29), int(-28), int(24), int(19), int(-28), int(-28), float64(-15.3)}, 1421)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []any{int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(0)}, 1329)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(8.3), int(0)}, 0)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []any{float64(2.5), float64(3.7), int(-5), int(-29), float64(10.5), int(-11), int(-14), float64(-15.3), int(-17), int(19), float64(17.92945384873627), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(10.5)}, 361)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(18), int(19), int(0), int(17), int(15), int(3)}, 1788)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []any{int(2), int(3), float64(4.5), float64(18.824471325684005), int(-16), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(-9.652220770073031), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5), float64(22.5)}, 1301)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []any{int(14), int(-12), int(-13), float64(2.5), float64(1.0850617393937045), float64(-6.669508313211382), float64(-5.6), int(-12)}, 0)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []any{int(2), int(3), float64(0.3936190703250906), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(0.6362946504056242)}, 986)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 25)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []any{int(12), int(14), int(-13), float64(2.5), float64(-3.7), int(19), float64(0.5), float64(-5.6), float64(0.5)}, 361)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []any{float64(10.7), float64(12.5), float64(-10.364742151078504), float64(-10.469233820442215), int(25), float64(-10.364742151078504)}, 625)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []any{float64(2.648235404448685), int(-2), float64(2.5), int(-20), int(2), float64(0.5), float64(9.9)}, 0)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []any{int(12), int(13), int(-11), int(-12), int(26), int(-13), float64(2.5), int(14), float64(-3.7), float64(0.5), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []any{int(5), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3)}, 50)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(1.0850617393937045), float64(-31.65305994277872), int(24), int(25), int(6), float64(2.968032886251095), int(5)}, 1060)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []any{int(0), int(0), int(1), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(0.5)}, 1)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(2.5221867302663594), int(-16), float64(20.2), float64(-12.03483119536696), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(6), int(24), int(1)}, 700)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-29), float64(3.7), float64(10.5)}, 410)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []any{int(15), int(3), int(5), int(7), int(9), int(9), int(11), int(13), int(15), int(17), int(19), int(0), int(13)}, 1804)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []any{int(-3), int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(20.2)}, 986)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []any{float64(2.648235404448685), int(-2), float64(2.5), int(-20), int(2), float64(-9.956554799457813), float64(9.9)}, 0)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []any{float64(0.6362946504056242), int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(18), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []any{float64(12.5), float64(-15.2), int(17), int(25), float64(-15.3), int(0)}, 914)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-28)}, 1035)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []any{int(1), float64(-14.5), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []any{int(12), int(3), int(5), int(0), int(7), int(3), int(9), int(11), int(13), int(14), int(15), int(17), int(19), int(20), int(15), int(19), int(19)}, 2285)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(15), int(6), float64(10.734885794872278)}, 225)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []any{int(0), int(1), int(0), int(-2), int(8), int(-4), int(5), int(19), int(6), float64(7.5), float64(2.648235404448685), float64(8.3)}, 387)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []any{int(2), int(7), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.4972309340547183), int(12), int(7), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(12), int(3)}, 958)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []any{int(12), int(13), float64(-14.182301239639925), int(-11), int(-12), int(26), int(-13), float64(2.5), float64(-3.7), float64(0.5)}, 169)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []any{int(21), int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(-10), int(15), int(17), int(19), int(0), int(13)}, 1995)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []any{int(12), int(10), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19), int(3)}, 1113)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(-5.5), int(-20), int(21), float64(22.5), int(21), float64(16.5)}, 1301)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []any{float64(2.5), float64(3.75), float64(-5.5), float64(3.75), float64(2.5), float64(2.5)}, 0)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(7)}, 1084)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []any{float64(2.5), float64(3.7), float64(2.14036723477313), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-16)}, 1035)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(16.5), int(-16), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(6), float64(-12.8)}, 699)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []any{int(5), float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), float64(-23.973108943994585), int(19), float64(21.9), float64(-23.8), int(24), int(25), int(-9), int(26), float64(-27.5), int(-29), int(-28), int(24), int(19), int(-28), int(-28), float64(-15.3), int(-14)}, 1421)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []any{int(1), int(3), float64(10.5), int(2), float64(6.699182334173166), int(0), int(-2), int(-4), int(9), int(-9), int(4), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []any{float64(2.5), int(-5), int(7), int(-4), float64(10.5), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), float64(-15.3)}, 1035)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []any{int(12), float64(-3.7), int(14), int(-12), int(-13), float64(2.5), float64(2.648235404448685), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []any{int(11), int(12), int(13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11), int(13)}, 459)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(25), int(26), float64(-27.5), int(-28), int(-28), int(7)}, 1084)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []any{float64(2.5), int(-5), int(7), int(-4), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), int(24), float64(2.676701348213358), int(25), int(26), int(-28), int(-29), float64(-15.3)}, 1035)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []any{int(1), float64(-14.5), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218), float64(-14.5)}, 50)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []any{float64(2.5), float64(3.7), float64(10.5), int(24), int(-20), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24)}, 986)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []any{int(12), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19), int(11)}, 1226)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []any{int(0), int(0), int(0), int(-1), int(-2), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6), int(-3)}, 25)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(21), float64(16.5), int(8)}, 1301)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(8), int(7), int(-3)}, 50)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []any{int(12), int(10), int(3), int(7), int(9), int(11), int(13), int(17), int(19), int(3)}, 1088)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(-23.8)}, 410)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(-12.8)}, 1035)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []any{int(8), int(0), int(1), int(0), int(0), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), float64(7.5), int(-4), int(0)}, 26)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(13), int(15), int(17), int(19), int(0), int(19), int(0)}, 1794)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []any{float64(2.5), float64(1.25), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), float64(-9.652220770073031), int(24), float64(-15.3), int(-16), int(19), float64(20.2), float64(22.222183404384843), float64(-23.8), int(24), int(25), float64(-27.5), int(-28), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(21.19279248083658), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []any{int(3), int(5), int(0), int(0), int(9), int(11), int(13), int(14), int(15), int(17), int(19), int(0), int(9)}, 1361)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []any{float64(0.6362946504056242), int(17), int(1), int(-3), float64(2.5), int(-20), float64(0.5), int(7)}, 339)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []any{int(3), float64(10.7), float64(10.5), float64(-15.2), int(17), int(2), int(2), float64(-14.182301239639925), int(0)}, 298)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []any{int(0), int(0), int(-3), int(0), int(-1), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6)}, 25)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []any{int(21), int(15), int(4), int(3), int(5), int(7), int(0), int(9), int(11), int(2), int(12), int(17), int(19), int(0), int(13)}, 1770)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []any{int(-4), float64(2.5), int(-20), float64(0.5), int(-29), float64(10.836770442711284)}, 0)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-28)}, 1035)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []any{float64(2.5), float64(3.7), float64(2.14036723477313), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-15)}, 1035)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []any{int(0), int(0), int(0), int(0), int(-2), int(-4), int(5), int(6), float64(7.5), int(-29), float64(8.3)}, 25)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(2.5221867302663594), int(-16), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(24), int(-5)}, 699)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []any{int(12), int(14), int(-11), int(-13), float64(2.5), float64(-3.7), float64(0.5), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), float64(-9.652220770073031), int(-14), float64(-15.3), int(-16), int(-17), int(19), float64(20.2), float64(0.6362946504056242), int(24), int(25), int(26), float64(-27.5), int(-28), int(-2), int(-29)}, 986)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(25), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), int(26)}, 1035)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []any{int(17), int(13), int(-11), int(-11), int(-13), float64(2.5), float64(-3.7), float64(-5.6), int(13)}, 627)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), int(21)}, 1301)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []any{int(12), int(3), int(5), int(0), int(7), int(3), int(9), int(15), int(11), int(13), int(15), int(17), int(19), int(15)}, 1788)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []any{int(1), int(-1), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19)}, 1321)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(8.3)}, 0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-4), int(6), float64(7.5), float64(8.3), int(0), int(-1)}, 0)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []any{int(0), int(0), int(0), int(0), int(9), int(-28), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-10), float64(8.3)}, 106)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []any{int(0), int(6), int(0), int(0), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6)}, 25)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-1), int(-9), int(1), int(0)}, 92)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), int(19), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(12), float64(6.699182334173166), int(21), float64(16.5), int(12)}, 1221)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []any{int(1), int(3), int(2), int(0), int(3), int(-18), int(-2), int(8), float64(4.5), float64(8.944995751091522), int(9), int(-9)}, 100)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []any{int(7), int(1), int(3), int(5), int(17), int(9), int(11), int(13), int(-15), int(17), int(19), int(17)}, 1683)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17)}, 969)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-17), int(19), float64(20.2), float64(21.9), float64(10.7), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(10.5)}, 410)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []any{float64(10.7), float64(9.70702024063259), float64(10.5), float64(-15.2), int(17), int(2), int(2), float64(-14.182301239639925), int(0)}, 289)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []any{int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19), int(1)}, 1331)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.5728382045605218), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(8)}, 860)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(2.5221867302663594), int(-16), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5), int(25), int(-5)}, 1324)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []any{int(0), int(24), int(0), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 25)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []any{int(12), int(10), int(1), int(3), int(4), int(7), int(9), int(11), int(13), int(17), int(19)}, 1080)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []any{int(17), int(1), int(3), int(0), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18)}, 1233)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []any{int(11), int(12), int(13), int(-12), int(-13), float64(1.25), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11), float64(-3.7)}, 290)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11), int(-13)}, 290)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []any{float64(-11.122111967328042), float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []any{float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), int(24), int(25), float64(4.98), int(6), float64(-27.5), int(-28), int(5), int(-28), float64(21.9), int(-14), float64(21.9)}, 1060)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(4.98), int(-4), int(17), int(5), int(6), int(16), float64(16.5), float64(8.3), int(0)}, 314)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), float64(0.6362946504056242)}, 986)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(8.3), int(0)}, 0)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []any{int(10), int(3), int(5), int(7), int(8), int(11), int(13), int(17), int(19)}, 1023)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []any{int(17), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), int(11), int(-3), int(12), int(-13), float64(2.5), int(-15), float64(22.037906984126526), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), int(21), int(-13)}, 1590)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(10), int(13), int(15), int(17), int(19), int(0), int(19), int(19), int(10)}, 2155)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []any{int(12), int(10), int(1), int(13), int(5), int(7), int(9), int(11), int(13), int(17), int(19), int(13)}, 1434)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []any{int(2), int(-21), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(21), float64(22.5), int(21), float64(16.5), int(8), int(2)}, 1301)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []any{int(0), int(-3), int(0), int(-1), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6)}, 25)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28)}, 1035)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []any{int(21), int(15), int(5), int(7), int(0), int(9), int(-28), int(11), int(-10), int(15), int(17), int(19), int(0), int(13)}, 1986)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []any{float64(2.5), float64(3.7), float64(2.14036723477313), int(7), float64(10.5), int(-11), float64(-12.8), float64(2.8693365079994013), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(-16)}, 1035)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []any{int(1), int(-15), int(16), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9), float64(0.5), int(7)}, 99)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []any{int(1), int(3), int(6), int(7), int(9), int(11), int(13), int(15), int(17), int(7), int(11)}, 1114)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []any{int(2), int(-15), float64(2.5), int(-20), float64(0.5), int(7), float64(9.9), int(7)}, 98)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29), int(19), int(-14)}, 1396)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(-15), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.90190053829884), int(21)}, 1301)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []any{int(7), int(3), int(5), int(7), int(9), int(11), int(13), int(-15), int(17), int(19), int(17)}, 1442)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []any{float64(2.5), float64(3.75), float64(-5.5), float64(4.941277999379585), float64(2.5), float64(2.5)}, 0)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []any{int(0), int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-1), int(-9), int(1), int(0)}, 92)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(0.5728382045605218), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-4), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28)}, 1035)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []any{int(13), int(10), int(3), int(5), int(7), int(11), int(13), int(14), int(17), int(14), int(19)}, 1192)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), float64(-12.8), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(7)}, 1084)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5), float64(2.5), int(-5)}, 1060)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []any{int(0), int(1), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), int(-13), float64(7.5), float64(8.3), int(0), int(-3)}, 26)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []any{float64(2.5), float64(3.7), int(-5), int(7), int(-4), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []any{int(21), int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(2), int(13), int(17), int(13)}, 1578)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []any{int(12), int(1), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(21), int(19), int(11)}, 1379)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []any{int(1), int(3), int(0), int(-3), int(-2), float64(4.5), float64(7.8), float64(15.059792296821433), int(9), int(-9), int(1)}, 92)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []any{int(1), int(-3), float64(2.5), int(-5), float64(9.9), int(7), int(-7)}, 50)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(4), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(0), int(0)}, 25)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(0), float64(7.5)}, 25)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(19), float64(20.2), float64(21.9), float64(-31.65305994277872), int(24), int(25), int(6), int(-28), int(5)}, 1060)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []any{int(1), int(3), int(6), int(-29), int(7), int(9), int(11), int(13), int(15), int(17), int(7), int(11)}, 1114)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(-21), float64(19.2), int(-20), int(21), float64(22.5), int(21)}, 1301)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []any{int(0), int(0), int(0), int(-28), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(-10), float64(8.3)}, 25)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(10), int(-9), int(0), int(2), float64(6.081421766136399)}, 10)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []any{float64(1.25), float64(2.5), float64(3.5639643956938984), float64(-5.5)}, 0)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []any{int(-18), int(-3), float64(2.5), int(-20), float64(0.5), int(7), float64(10.836770442711284)}, 49)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(-16), int(6), float64(7.5), float64(0.5), int(-3)}, 0)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []any{int(0), int(0), int(0), int(0), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6), int(0)}, 25)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []any{float64(10.7), float64(12.5), float64(-10.364742151078504), int(25), float64(-10.364742151078504), float64(10.7)}, 625)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []any{float64(10.81233619902244), int(1), int(3), float64(9.1), int(2), float64(6.699182334173166), int(0), int(-3), int(18), float64(4.5), float64(8.944995751091522), int(9), int(2), float64(6.699182334173166), int(9)}, 172)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []any{float64(2.5), float64(3.7), int(-5), int(-29), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(25), int(26), float64(-27.5), int(-28), int(8), float64(3.7), float64(10.5)}, 1035)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []any{int(2), int(3), float64(2.968032886251095), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(2.5), int(-15), float64(16.5), int(17), int(18), float64(8.3), int(-20), int(21), float64(22.5), int(21), int(-20)}, 1301)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []any{int(21), int(15), int(5), int(7), int(0), int(9), int(-28), int(11), int(-10), int(15), int(17), int(19), int(0), int(13), int(7), int(17)}, 2324)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []any{int(17), float64(12.5), float64(-15.2), int(17), int(25), int(12), int(0)}, 1203)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []any{float64(2.5), float64(3.7), int(-5), int(24), int(7), int(-4), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(23), int(25), int(26), int(-28), int(-29), int(19)}, 1925)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []any{float64(10.7), float64(-15.882233515109174), int(17), int(2), int(2), int(0), int(-21), int(2)}, 289)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []any{int(1), int(3), int(5), int(7), int(0), int(9), int(13), int(-4), int(17), int(19), int(19)}, 1345)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []any{int(11), int(12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-11)}, 121)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []any{int(0), int(0), int(1), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6)}, 26)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []any{int(3), int(5), int(7), int(0), int(9), int(11), int(15), int(17), int(19), int(0), int(13)}, 1329)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(12), float64(6.699182334173166), int(21), float64(16.5), int(12), float64(6.699182334173166)}, 860)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []any{int(1), int(3), int(0), int(5), int(7), int(0), int(-17), int(9), int(11), int(13), int(15), int(17), int(18), int(19), int(3)}, 1339)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []any{int(0), int(0), int(0), int(-4), int(-1), int(-2), int(-3), int(-12), int(-4), int(5), int(-4), float64(7.5), int(-4), int(-3), float64(7.5)}, 25)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []any{int(1), int(-1), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(18), int(19), int(5)}, 1346)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []any{int(1), int(3), float64(11.361205730129923), int(2), int(-3), float64(4.5), float64(8.944995751091522), int(-9)}, 10)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-2), float64(8.944995751091522), int(-4), int(9), int(-9), float64(6.699182334173166), int(2)}, 91)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(8.944995751091522), int(-3), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []any{int(2), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.4972309340547183), int(12), int(7), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(12), int(3)}, 909)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []any{int(0), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(7.791719660194293), int(0), int(0)}, 25)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []any{float64(12.5), float64(-15.2), int(17), int(25), int(0)}, 914)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []any{int(-4), float64(2.5), float64(7.791719660194293), int(-20), float64(0.5), int(-29), float64(10.836770442711284)}, 0)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []any{int(15), int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(17), int(19), int(1), int(19)}, 1916)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []any{float64(-11.122111967328042), float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(6), float64(-27.5), int(-28), int(5), float64(2.5)}, 1060)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []any{int(1), float64(1.9744036171913348), float64(2.5), int(16), float64(0.5728382045605218), float64(0.5), int(7), float64(-0.28556197592491217), float64(9.9), int(-20), float64(0.5728382045605218)}, 50)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []any{int(-4), float64(2.5), float64(7.791719660194293), int(-20), float64(-3.7), int(-29), float64(10.836770442711284), float64(0.5)}, 0)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []any{int(0), int(0), int(0), int(0), int(-2), int(-4), int(-28), int(5), int(6), float64(7.5), int(-1), float64(8.3)}, 25)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []any{float64(2.5), float64(3.7), int(-5), int(-29), float64(10.5), int(-11), int(-28), float64(-15.3), int(-17), int(19), float64(17.92945384873627), float64(21.9), float64(-23.8), int(24), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), float64(10.5)}, 361)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []any{int(0), int(0), int(0), int(0), int(-2), int(-3), float64(4.98), int(-4), int(17), int(6), int(6), int(16), float64(16.5), float64(8.3), int(0)}, 289)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []any{int(1), int(-3), float64(1.9744036171913348), float64(2.5), int(-20), float64(0.5728382045605218), float64(0.5), int(7), float64(9.9), int(-20), float64(9.9), float64(2.5)}, 50)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []any{float64(3.7), int(-5), int(-29), int(7), float64(-23.973108943994585), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(26), float64(-27.5), int(-28), int(-29), float64(3.7), float64(10.5), int(-5), int(19)}, 771)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []any{int(0), int(6), int(0), int(0), int(6), int(-3), int(-4), int(5), int(6), float64(10.734885794872278), int(6), float64(10.734885794872278)}, 25)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []any{int(17), float64(10.7), float64(12.5), float64(-15.2), int(17), int(25), int(0), float64(-15.2)}, 1203)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []any{int(7), int(3), int(5), int(7), int(9), int(-20), int(13), int(-15), int(17), int(19), int(17)}, 1321)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []any{int(0), int(0), int(1), int(0), int(-2), int(-3), float64(9.42570364349231), int(-4), int(5), int(6), float64(7.5), float64(8.3), int(6), float64(8.342295356475393), float64(7.5)}, 26)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []any{int(12), int(10), int(1), int(3), int(5), int(9), int(11), int(13), int(15), int(17), int(19)}, 1281)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []any{int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), int(6), int(0)}, 25)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []any{int(1), int(3), int(18), int(2), int(0), int(-3), int(-2), int(9), int(-9), int(-9)}, 91)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []any{int(0), int(0), int(0), int(0), int(-2), int(-4), int(-28), int(5), int(6), float64(7.5), int(-1), float64(8.3), int(0)}, 25)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(-3), int(-2), float64(8.944995751091522), int(-4), int(9), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []any{float64(2.5), float64(3.7), int(7), float64(10.5), int(-11), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(20.2)}, 1035)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []any{int(0), int(1), int(3), int(0), int(5), int(7), int(0), int(9), int(11), int(13), int(1), int(17), int(18), int(-3)}, 745)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []any{int(2), int(3), float64(4.5), int(6), int(8), int(-7), int(8), float64(9.1), float64(-10.5), int(11), float64(0.5728382045605218), int(12), int(-13), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-14), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []any{int(1), int(3), int(2), float64(6.699182334173166), int(0), int(4), int(-2), float64(4.5), float64(8.944995751091522), int(9), int(0), int(2), float64(6.699182334173166)}, 91)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(4.941277999379585), float64(-15.3), int(-16), int(19), float64(20.2), float64(22.220999649203225), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(5), float64(2.5)}, 1060)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []any{int(1), int(-3), int(-20), float64(0.5), float64(9.9)}, 1)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []any{int(-1), int(0), int(0), int(0), int(-2), int(-3), int(-4), int(5), int(6), int(-29), float64(8.3), int(0)}, 25)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []any{int(3), int(0), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(3.578420498601563), float64(8.3), int(0), int(0), int(-29)}, 34)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []any{int(-29), float64(2.5), float64(3.7), int(7), float64(10.5), int(24), int(-20), int(-11), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(-10), int(24), int(25), int(-9), int(26), float64(-27.5), int(-28), int(-29), int(-28), int(24), int(19), int(-11)}, 1396)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []any{int(12), int(10), int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19), int(10)}, 1105)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []any{int(-2), int(-4), float64(3.7), int(-5), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(0.6362946504056242), float64(-23.8), int(24), int(25), int(26), float64(-40.96916340011073), int(-28), int(-29)}, 986)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []any{int(12), int(10), int(1), int(13), int(5), int(7), int(9), int(11), int(24), int(17), int(19), int(13)}, 1265)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []any{float64(2.5), float64(3.7), int(7), float64(10.5), float64(23.54893364652937), int(-11), int(-14), float64(-15.3), int(-16), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-28), float64(20.2)}, 1035)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []any{int(12), float64(-3.7), int(14), int(-12), int(-13), float64(2.5), float64(-5.6), int(12)}, 0)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []any{int(3), int(5), int(7), int(0), int(9), int(11), int(13), int(15), int(-1), int(17), int(2), int(19), int(9)}, 1410)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []any{int(2), int(4), int(6), int(8), int(10), int(12)}, 0)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []any{int(0)}, 0)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []any{int(-1), int(-3), int(-5), int(-7)}, 0)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []any{float64(0.5), float64(1.5), float64(2.5), float64(3.5)}, 0)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []any{int(4), int(8), int(12), int(16)}, 0)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []any{int(-1), int(0), int(1), int(2)}, 1)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []any{int(1), int(3), int(5), int(7)}, 84)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []any{int(99999)}, 9999800001)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []any{int(88888)}, 0)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []any{int(1), int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9)}, 51)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-14), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(2), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-14), int(-20), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []any{int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-9)}, 90)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []any{int(11), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 731)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []any{int(3), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(-14.5)}, 860)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(19.2), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7)}, 860)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(10.5), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(19.2), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(15), int(17)}, 800)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []any{float64(2.5), float64(3.7), int(-5), int(-13), float64(10.5), int(-11), float64(-12.8), int(-14), float64(10.5), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(2.206800561418771), float64(19.2), int(-28), int(-29), int(-28), int(-18)}, 986)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1555)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9), int(7)}, 99)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 121)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 851)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(5)}, 1355)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []any{int(3), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []any{int(1), int(10), int(3), int(5), int(25), int(9), int(11), int(13), int(15), int(17), int(19)}, 1906)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []any{int(1), int(3), int(2), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), int(19)}, 452)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(15), int(14), int(17), int(19), int(15)}, 1434)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []any{int(1), int(3), int(5), int(7), int(9), int(15), int(11), int(13), int(15), int(17)}, 1194)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 860)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(2)}, 289)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), int(-13), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []any{int(11), int(12), int(13), int(-11), int(-13), float64(2.5), float64(-3.7), int(-12), float64(4.98), float64(-5.6), float64(2.5)}, 290)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-5)}, 1035)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 860)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []any{int(1), int(3), int(16), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(5)}, 1355)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []any{int(11), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(15), int(17), int(15)}, 1025)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []any{int(1), int(10), int(3), int(5), int(25), int(10), int(11), int(13), int(15), int(17), int(19)}, 1825)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), int(-9), float64(7.8)}, 91)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(2), int(0), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []any{int(3), int(3), float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(15), int(7), float64(9.9), int(7), float64(0.5)}, 324)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(6)}, 860)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []any{float64(2.5), float64(3.7), int(-5), int(6), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-5)}, 986)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []any{int(1), int(-3), float64(2.5), int(-5), float64(20.2), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 562)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []any{int(1), int(1), int(-3), float64(2.5), float64(1.810842044222636), int(-5), float64(0.5), int(7), int(7), float64(8.3), float64(9.9)}, 100)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []any{int(11), int(12), int(13), int(-11), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []any{int(11), int(21), int(13), int(-12), int(-13), float64(2.5), int(12), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 674)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []any{int(11), int(12), int(6), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(4.98), int(-11), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []any{int(-13), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), float64(2.5)}, 290)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []any{int(11), int(12), int(6), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-11), int(-13), float64(2.5), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(7), float64(9.9), int(-5)}, 50)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-20), int(-12), int(-13), float64(6.151118598868697), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6), int(11)}, 242)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []any{int(-2), float64(-25.57437550460835), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(-3.7), int(-11), float64(-12.8), int(-14), int(-16), int(-15), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []any{float64(10.7), float64(-13.76813776755044), float64(12.5), float64(-15.2), int(17)}, 289)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(7), float64(8.3), float64(9.9), int(-5), float64(2.5)}, 50)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []any{int(11), int(21), int(13), int(8), int(-12), int(-13), float64(2.5), float64(-3.7), float64(10.7), float64(-5.6), int(-11)}, 731)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []any{int(1), int(3), int(2), int(2), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), int(19), int(-2)}, 452)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(0), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []any{int(1), int(-3), float64(2.5), float64(12.789370684596095), int(-5), float64(0.5), int(7), float64(9.9), int(7)}, 99)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []any{int(1), int(1), int(-3), float64(2.5), float64(1.810842044222636), int(-29), int(-5), float64(0.5), int(7), int(7), float64(8.3), float64(9.9), int(-29)}, 100)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []any{int(1), int(-3), float64(2.5), float64(12.789370684596095), int(-5), float64(0.5), int(7), float64(9.9), int(7), int(1)}, 100)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), int(-5), float64(2.5), float64(2.5)}, 2)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(-5.7603349349600625), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(-7)}, 860)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(16), int(17), int(19)}, 1330)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []any{int(11), int(12), int(0), int(-12), int(13), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []any{int(11), int(12), int(13), float64(6.155344945827703), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-12)}, 290)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []any{int(1), int(2), int(5), int(7), int(9), int(11), int(15), int(17)}, 791)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(16), int(0), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(21.9), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), float64(22.5)}, 860)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19)}, 1105)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), float64(7.8), int(-9)}, 91)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []any{int(11), int(12), int(12), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []any{int(11), int(12), int(12), int(-11), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(-3.7)}, 121)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(15), int(14), int(17), int(19), int(15), int(19)}, 1795)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []any{int(1), int(-3), float64(2.5), float64(12.789370684596095), int(-5), float64(0.5), int(7), float64(9.9), int(7), int(1), int(1)}, 101)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []any{float64(2.5), float64(3.7), int(-5), float64(4.5), int(6), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-5), int(-15)}, 986)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []any{int(1), int(-3), int(-7), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9), float64(0.5)}, 50)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(15), int(17), int(5)}, 825)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []any{int(11), int(12), float64(12.789370684596095), int(12), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []any{int(11), int(12), int(13), int(-11), int(8), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []any{float64(2.5), float64(3.7), int(-5), float64(-23.50074373671861), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 674)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []any{int(1), int(3), int(5), int(8), int(7), int(9), int(13), int(15), int(14), int(17), int(19), int(15)}, 1434)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(16.8730635439027), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []any{int(11), int(12), int(13), int(-1), int(-11), int(7), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 339)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98)}, 290)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []any{int(1), float64(2.5), int(-5), float64(20.2), int(7), float64(9.9)}, 50)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []any{int(1), float64(2.5), int(-5), float64(20.2), float64(9.9)}, 1)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), int(-5), float64(20.2), float64(2.5), float64(2.5)}, 2)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []any{int(11), int(18), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []any{int(1), int(-3), float64(-12.8), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), int(-5), float64(2.5), float64(2.5), int(1)}, 3)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9), int(-3)}, 50)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 739)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []any{int(11), int(12), int(12), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98)}, 121)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(7), float64(12.212849163536172), int(-5)}, 50)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 290)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []any{float64(10.7), float64(12.5), float64(-15.2), float64(10.769195595573965), int(17), int(2)}, 289)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []any{float64(4.98), float64(1.25), float64(2.5), float64(3.75), float64(-3.7)}, 0)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []any{int(3), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.221265044605552), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []any{int(1), int(10), int(3), int(5), int(9), int(25), int(9), int(11), int(13), int(15), int(17), int(19)}, 1987)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []any{int(1), int(12), int(5), int(7), int(9), int(11), int(15), int(17)}, 791)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(-5.7603349349600625), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(6), int(-7)}, 860)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []any{int(3), int(3), float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), int(-20), float64(22.5), int(6), float64(-10.5)}, 428)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []any{float64(2.5), int(9), float64(3.7), float64(-23.50074373671861), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), int(-17), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-28)}, 755)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []any{int(1), int(3), int(5), int(7), int(9), int(15), int(11), int(14), int(15), int(17)}, 1025)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []any{int(1), int(10), int(3), int(5), int(25), int(9), int(11), int(13), int(15), int(19)}, 1617)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26), int(-2)}, 1035)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []any{int(2), int(-12), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(18)}, 851)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(4.3534083434836495), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26), int(-2)}, 1035)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []any{float64(4.5), int(8), int(26), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(18), float64(19.2), int(-20), int(21), float64(22.5), float64(16.5)}, 562)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), int(-13)}, 290)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []any{float64(3.7), int(-5), float64(-23.50074373671861), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 674)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(16), int(17), int(19), int(9)}, 1411)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []any{int(11), int(12), int(-11), int(-13), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(4.9981823539009556), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), int(-13), int(-13), int(-12)}, 290)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []any{int(11), float64(4.5), int(12), int(13), int(-11), int(-12), int(-13), float64(-15.3), float64(4.98), float64(-5.6), float64(4.98), int(-13)}, 290)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []any{int(2), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), int(18), float64(-15.3), int(-20), float64(18.350475735262307), int(21), float64(22.5), int(-7), int(6)}, 851)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []any{int(1), int(-3), float64(2.5), float64(1.810842044222636), int(-5), float64(2.5319226863928144), float64(0.5), int(7), int(7), float64(8.3), float64(9.9)}, 99)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []any{int(1), int(3), int(8), int(5), int(7), int(9), int(13), int(15), int(14), int(17), int(19), int(15), int(19)}, 1795)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []any{int(0), float64(2.5), float64(3.7), int(-5), int(-13), float64(10.5), float64(-12.8), int(-14), float64(10.5), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(2.206800561418771), float64(19.2), int(-28), int(-29), int(-28), int(-18)}, 986)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []any{int(1), int(-12), float64(2.5), int(-5), float64(0.5), int(15), int(7), float64(12.789370684596095), int(8), float64(0.5)}, 275)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(4.98), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(-14.5)}, 860)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), float64(-3.7)}, 121)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []any{int(1), int(10), int(3), int(5), int(25), int(9), int(11), int(13), int(15), int(19), int(15)}, 1842)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []any{float64(10.7), float64(-15.2), int(17), float64(-14.5), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(-3), int(-5)}, 1)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []any{int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 739)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []any{int(11), int(12), int(-11), int(-13), int(-13), float64(2.5), float64(3.389086184540945), float64(-3.7), float64(4.98), float64(-5.6), int(12)}, 121)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []any{int(11), int(12), int(14), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(-7), float64(19.2), int(-20), int(-12), float64(22.5)}, 410)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-10.5), float64(4.98), float64(-5.6), float64(4.98), int(-13)}, 290)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []any{int(11), int(12), int(13), int(-1), int(-11), int(7), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(7), int(7)}, 437)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(3), int(15), int(14), int(15), int(19), int(13)}, 1323)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []any{float64(-13.76813776755044), float64(10.769195595573965), float64(-15.2), int(17)}, 289)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(7), int(3), int(15), int(14), int(15), int(19), int(13)}, 1372)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []any{int(1), int(3), int(5), int(7), int(13), int(11), int(13), int(15), int(16), int(17), int(19), int(9)}, 1499)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []any{int(1), int(-3), float64(2.5), float64(16.5), float64(1.810842044222636), int(-5), float64(2.5319226863928144), float64(0.5), int(7), int(24), int(7), float64(8.3)}, 99)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(4.9981823539009556), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), int(-13), int(-13), int(12)}, 290)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []any{int(11), int(12), int(12), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(4.98), int(-12)}, 121)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(15), int(7), float64(9.9), int(14), int(7), float64(0.5), int(1)}, 325)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []any{int(1), int(3), int(5), int(7), int(9), int(15), int(17)}, 679)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []any{int(1), int(0), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(-18), int(0), float64(22.5), int(9), int(-9), float64(7.8), int(-9)}, 82)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.6189650044754096), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 121)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6), int(-11)}, 121)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []any{int(12), int(14), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []any{int(11), int(12), int(14), int(-11), int(-13), float64(10.5), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(-5.7603349349600625), float64(9.1), float64(-10.5), int(11), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), int(9), float64(22.5), int(-7), int(-7)}, 941)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(8.3), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), float64(16.8730635439027), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(16.8730635439027)}, 290)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []any{int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(17)}, 1028)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []any{int(11), int(12), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []any{int(1), int(-3), float64(2.5), float64(12.789370684596095), int(-5), int(7), float64(9.9), int(7)}, 99)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []any{int(-2), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-40.42942153118499), int(-28), int(-29), int(26), int(-16)}, 1035)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []any{int(11), int(12), int(13), int(-1), int(-11), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(7), int(7)}, 388)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []any{int(11), int(12), int(13), int(-11), int(8), int(-13), int(6), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-12), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-16), float64(21.9), int(-29)}, 674)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []any{int(12), int(12), int(-11), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(-3.7)}, 0)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), int(20), float64(20.2), float64(21.9), int(25), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-18), int(-29), int(-5)}, 1660)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []any{int(2), int(-12), int(24), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(18)}, 851)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(19.2), int(-28), int(-29), int(24)}, 1035)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []any{int(2), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), int(18), float64(-15.3), int(-20), float64(18.350475735262307), int(21), float64(22.5), int(-7)}, 851)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(-21), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 851)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.5), float64(7.8), int(9), int(-1), int(-9)}, 91)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(7), int(3), int(15), int(9), int(14), int(15), int(19), int(13)}, 1453)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []any{int(-2), int(-5), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []any{int(1), int(-3), float64(2.5), float64(16.5), float64(1.810842044222636), int(-5), float64(2.5319226863928144), float64(0.5), int(7), int(24), int(7), float64(8.3), int(-5)}, 99)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), float64(5.170954487059516), int(-9)}, 91)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []any{int(11), int(12), int(13), int(-11), int(-12), int(-12), int(-13), float64(2.5), float64(-10.5), float64(4.98), float64(-5.6), float64(4.98), int(-13), int(-12)}, 290)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []any{int(1), int(-3), float64(-12.8), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), int(-5), float64(2.5), float64(2.5), int(1), float64(4.3534083434836495), int(1)}, 4)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []any{int(11), int(12), int(12), int(-11), int(-13), float64(2.5), float64(4.98), float64(-5.6), int(12)}, 121)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []any{int(1), int(3), int(2), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), float64(-27.5), int(19), int(9)}, 533)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []any{int(1), int(-3), float64(2.5), float64(12.789370684596095), int(-5), float64(-0.34098815114353487), int(7), float64(9.9), int(7), int(1)}, 100)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []any{int(11), int(12), int(-11), int(-13), int(-13), float64(2.5), float64(3.389086184540945), float64(-3.7), float64(4.98), int(21), float64(-5.6), int(12)}, 562)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(5.008665487009396), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(6), int(-7)}, 860)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []any{float64(2.5), float64(3.7), int(-5), int(18), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(20), float64(20.2), float64(21.9), int(25), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-18), int(-29), int(-5)}, 1299)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []any{float64(10.795901326035837), int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(7), float64(9.9), int(-3), float64(9.9)}, 50)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []any{int(1), int(3), int(2), int(0), int(-8), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), float64(5.170954487059516), int(-9), int(-2)}, 91)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []any{int(0), int(-3), float64(2.5), float64(1.810842044222636), int(-5), float64(2.5319226863928144), float64(0.5), int(7), int(8), float64(8.3), float64(9.9)}, 49)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-4.491223031622146), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []any{int(12), int(14), int(-11), int(-12), int(-14), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 0)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), int(-18), float64(-5.444953180705854), int(3), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), int(-13), float64(-5.6)}, 299)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []any{int(1), int(-3), float64(2.5), int(-4), float64(10.5), int(-3), int(-5)}, 1)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []any{int(11), int(12), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), int(1), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 732)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []any{int(12), int(13), int(-8), int(-13), float64(-6.041764742998405), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []any{int(11), int(21), int(13), int(-11), int(-12), int(-13), int(12), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 731)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []any{int(1), int(3), int(7), int(9), int(11), int(15), int(17), int(15)}, 1000)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []any{int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-4.491223031622146), int(-10), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []any{int(11), int(12), int(-13), int(-13), float64(2.5), float64(3.389086184540945), float64(-3.7), float64(4.98), int(21), float64(-5.6), int(12)}, 562)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []any{int(1), int(3), int(2), int(0), int(-3), int(5), float64(4.5), float64(7.8), int(9), int(-1), int(-9)}, 116)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []any{int(11), float64(12.789370684596095), int(12), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.444953180705854)}, 121)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(-5.7603349349600625), float64(9.1), float64(-10.5), int(11), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), int(9), float64(22.5), int(-7), int(-7), int(-13)}, 941)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-10), int(26), float64(-27.5), int(-28), int(-29), int(-17), int(26)}, 1035)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []any{float64(10.7), float64(12.5), float64(-15.2), int(21), int(17), float64(-14.5), int(16), int(0), int(0), float64(-5.6), float64(-15.2)}, 730)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []any{int(11), int(21), int(13), int(-11), int(-12), int(-14), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(11)}, 852)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []any{int(11), int(12), int(-11), int(11), int(-13), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-13), float64(4.98)}, 242)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(7), int(26), float64(2.5), float64(19.2), int(-28), int(-29), int(24)}, 1084)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []any{int(-2), int(-4), float64(3.7), int(-5), int(-15), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), float64(-27.5), int(-2), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []any{int(1), int(3), int(2), int(0), int(-3), int(5), float64(4.5), float64(7.8), int(-3), int(-1), int(-9)}, 35)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []any{int(-14), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-4.491223031622146), float64(4.98), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []any{int(1), int(3), int(-3), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), float64(7.8), int(-10)}, 91)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26), int(26)}, 1035)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []any{int(11), int(12), int(6), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(4.98), int(-12), float64(4.98), float64(-5.6), float64(4.98)}, 290)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []any{int(1), int(5), int(7), int(13), int(11), int(13), int(15), int(16), int(17), int(19), int(9), int(13)}, 1659)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []any{int(11), int(21), int(13), int(-12), int(-13), float64(2.5), int(12), int(2), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []any{int(11), int(21), int(13), int(-12), int(-13), float64(2.5), int(2), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(-10), int(7), float64(9.9), int(7), float64(0.5)}, 99)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []any{int(11), int(12), int(13), int(-1), int(-11), int(7), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(7), int(7)}, 437)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []any{int(11), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), int(1), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 732)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), float64(-25.57437550460835), int(-20), float64(12.73484605624031), float64(12.789370684596095), int(21), float64(22.5), int(6), int(-7)}, 860)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []any{int(11), int(12), int(13), int(-11), int(-13), int(-13), int(-12), float64(-5.444953180705854), int(-20), int(-13), float64(6.151118598868697), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), float64(-5.6), int(-11)}, 290)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []any{int(1), int(3), int(0), int(-3), int(-2), float64(4.5), int(9), int(-8)}, 91)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), float64(10.5), int(24), int(6), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1035)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []any{float64(10.7), float64(18.126384464325714), float64(-15.2), int(17), float64(-14.5), int(2), int(0), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []any{int(11), int(12), int(14), int(-11), int(-13), float64(10.5), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []any{int(3), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 739)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []any{int(-13), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-11), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6)}, 169)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []any{int(1), int(3), int(2), int(0), int(-3), int(-2), float64(5.672044621585341), float64(7.8), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []any{int(11), int(12), int(21), int(13), int(-11), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 731)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []any{int(11), int(12), int(12), int(-11), int(-13), int(6), int(-12), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(11), float64(2.5)}, 242)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []any{int(1), int(1), int(0), int(0), int(1), int(0), int(0), int(0), int(0), int(0)}, 3)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []any{int(11), int(12), int(-13), int(-12), int(-13), float64(2.6189650044754096), float64(4.156084318843158), float64(-3.7), float64(3.7246169042982054), float64(-5.6), float64(4.98)}, 121)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []any{int(11), float64(4.5), int(12), int(13), int(-11), int(-11), int(-13), float64(-15.3), float64(4.98), float64(-5.6), float64(4.98), int(-13), float64(4.5), int(-13)}, 290)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []any{int(11), int(12), int(12), int(13), int(-12), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(7), int(3), int(15), int(9), int(14), int(15), int(20), int(13)}, 1092)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-10.5), float64(4.98), float64(-5.6), float64(4.98), int(-13), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []any{float64(10.7), int(20), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(0), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(4.98), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(-19.929636667110636), float64(12.789370684596095), int(21), float64(-14.5)}, 860)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []any{int(1), int(-3), float64(-12.8), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), float64(2.5), float64(2.5), int(1), float64(4.3534083434836495), int(1)}, 4)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []any{int(1), float64(2.5), int(-5), float64(20.2), float64(20.75271395309502), float64(9.9)}, 1)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17), int(19), int(1)}, 1106)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(11), int(17), int(19), int(11)}, 1347)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), int(11), int(11)}, 532)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []any{int(19), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6)}, 1100)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(19), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(18), float64(19.2), int(-14), int(-20), int(21), float64(22.5)}, 1221)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []any{int(6), float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []any{int(-2), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-40.42942153118499), int(-28), int(-29), int(26), int(-16)}, 674)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(4.3534083434836495), int(-14), int(12), int(-18), int(19), float64(-12.8), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26), int(-2)}, 1035)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []any{int(11), int(12), int(12), int(-11), int(-13), int(6), int(-12), int(-12), int(-5), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(11), float64(2.5)}, 242)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []any{int(-2), int(21), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(-10), int(26), float64(-27.5), int(-28), int(-29), int(-17), int(26)}, 1476)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []any{int(11), int(12), int(16), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98)}, 290)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []any{int(11), int(12), int(14), int(13), int(16), int(-13), float64(10.5), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-3.583135907529582), float64(-5.6), int(14)}, 290)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []any{int(1), int(-3), float64(2.5), float64(0.8323171393377669), float64(1.810842044222636), int(-5), float64(2.5319226863928144), float64(0.5), int(7), int(7), float64(8.3), float64(9.9)}, 99)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []any{int(11), int(12), int(13), int(-11), int(-12), int(-12), int(-13), float64(2.5), float64(-10.5), float64(4.98), float64(-5.6), float64(4.98), int(-13), int(-12), int(-12)}, 290)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []any{int(1), int(1), int(-3), float64(-15.3), float64(1.810842044222636), int(-5), float64(0.5), int(7), int(7), float64(8.3), float64(-3.583135907529582)}, 100)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []any{int(11), int(12), int(12), int(-11), int(-13), float64(-3.7), float64(4.98), float64(-5.6), float64(-3.7)}, 121)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(-14.5)}, 860)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []any{int(11), float64(-40.42942153118499), int(12), float64(12.789370684596095), int(12), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []any{int(1), int(3), int(-13), int(7), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1530)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []any{int(0), float64(2.5), float64(3.7), int(-5), int(-13), float64(10.5), float64(-12.8), int(-14), float64(10.5), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(2.206800561418771), int(-28), float64(19.2), int(-28), int(-29), int(-28), int(-18)}, 986)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []any{int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(17), int(-7)}, 1028)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []any{int(3), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(-5), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(21)}, 1180)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []any{int(1), int(3), int(7), int(10), int(13), int(7), int(-14), int(3), int(15), int(9), int(14), int(15), int(19), int(13)}, 1347)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []any{int(11), int(12), int(-9), int(26), int(-13), float64(-3.7), float64(4.98), float64(-5.6), float64(-3.7)}, 121)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(17)}, 744)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []any{int(12), int(14), int(-11), int(-12), int(-14), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 0)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []any{int(11), int(12), int(-13), int(-12), int(-13), float64(2.6189650044754096), float64(4.156084318843158), float64(-3.7), float64(3.7246169042982054), float64(-5.6), float64(4.98), float64(3.7246169042982054)}, 121)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(4.9981823539009556), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), int(-13), float64(-3.59589136076449), int(-13), int(-12)}, 290)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(7), int(3), int(15), int(9), int(14), int(19), int(13)}, 1228)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(3.7), int(-11), float64(-12.8), int(9), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1116)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []any{int(11), int(12), int(21), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), float64(4.98)}, 731)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []any{int(1), int(-3), float64(-12.8), int(-5), float64(10.5), int(1), float64(8.173192029810098), float64(9.9), int(-5), float64(2.5), float64(2.5), int(1)}, 3)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []any{int(2), int(3), float64(4.5), int(-10), int(-7), int(8), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(-14.5)}, 860)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []any{float64(-13.76813776755044), float64(10.769195595573965), float64(-15.2), int(17), int(18)}, 289)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []any{int(1), int(3), int(0), int(-3), int(-2), float64(4.5), int(14), int(9), int(-9)}, 91)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []any{int(1), int(3), int(2), int(-2), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), float64(-27.5), int(19), float64(-25.57437550460835), int(9)}, 533)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []any{int(12), int(14), int(-11), int(-12), int(-13), float64(2.5), int(15), float64(-4.6344929368550885), float64(4.98), float64(-5.6)}, 225)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []any{int(2), int(3), float64(4.5), int(6), float64(-14.5), int(-7), int(8), float64(21.63633519199636), float64(21.9), float64(-10.5), int(2), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), float64(22.5)}, 739)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []any{int(11), int(12), int(12), int(-11), int(-13), int(6), int(-12), int(-12), int(-5), int(-13), float64(4.156084318843158), float64(-3.7), float64(4.98), int(11), float64(2.5)}, 242)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(19)}, 1396)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(19.2), int(-28), float64(20.2), int(-29)}, 1035)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []any{int(0), int(1), int(0), int(0), int(-1), int(-2), int(-3), int(-4), int(5), int(6), float64(7.5), float64(8.3), float64(7.5)}, 26)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []any{int(1), int(3), int(5), int(7), int(11), int(13), int(15), int(17), int(19), int(5), int(24), int(1)}, 1275)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []any{int(-2), int(-4), float64(2.5), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []any{int(11), float64(4.5), int(12), int(13), int(-12), int(-13), float64(-15.3), float64(4.98), float64(-5.6), float64(4.98), int(-13), int(-13)}, 290)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []any{int(1), int(3), int(5), int(7), int(9), int(13), int(3), int(15), int(14), int(19), int(13)}, 1098)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []any{int(11), int(12), int(12), int(-11), float64(2.5), int(12), float64(4.98), float64(-5.6), int(12)}, 121)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []any{int(1), int(-3), float64(2.5), int(-5), float64(0.5), int(15), int(7), float64(9.9), int(14), int(7), float64(0.5), int(1), int(1)}, 326)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []any{int(11), int(12), int(13), float64(6.155344945827703), float64(9.9), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), int(-12), float64(6.155344945827703)}, 290)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []any{int(11), int(12), int(6), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(4.98), int(-12), float64(4.98), float64(-5.6), int(13), float64(4.98)}, 459)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []any{float64(-6.2258819587343535), float64(1.25), float64(-5.5)}, 0)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []any{int(11), int(12), int(12), int(-11), int(-13), int(6), int(-12), int(10), int(-5), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(8), float64(2.5), int(-13)}, 121)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-15)}, 1035)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []any{int(11), int(17), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6)}, 410)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(-15), int(18), float64(-15.3), float64(-25.729223007661275), int(-20), float64(12.73484605624031), float64(12.789370684596095), int(21), float64(22.5), int(6), int(-7)}, 571)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []any{float64(4.5), float64(6.155344945827703), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), int(-15), float64(16.5), int(17), int(-7), float64(19.2), int(-20), int(-12), float64(22.5)}, 410)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []any{int(11), int(21), int(-11), int(-12), int(-13), int(12), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 562)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []any{float64(-4.10277947898782), int(11), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-4.491223031622146), float64(4.98), float64(5.170954487059516), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []any{int(18), int(1), int(3), int(5), int(7), int(9), int(15), int(11), int(13), int(15)}, 905)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []any{int(6), float64(10.7), float64(12.5), float64(-15.2), int(17), float64(10.795901326035837), int(2), int(0)}, 289)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []any{int(1), int(-12), float64(2.5), int(-5), float64(0.5), int(15), int(7), float64(18.126384464325714), int(8), float64(0.5)}, 275)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []any{int(11), int(12), int(-14), int(-13), float64(-4.85706789926375), float64(3.389086184540945), float64(-3.7), float64(4.98), int(21), float64(-5.6), int(12)}, 562)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []any{int(1), int(-3), float64(2.5), int(-5), float64(10.5), int(7), int(-7), float64(9.9), int(-5)}, 50)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []any{float64(10.7), float64(-13.76813776755044), float64(-5.5), float64(12.5), float64(-15.2), int(17)}, 289)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []any{int(11), int(12), int(-13), int(-13), float64(2.5), float64(3.389086184540945), float64(-3.7), float64(4.98), float64(-5.6), int(12), int(11)}, 242)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []any{int(1), int(3), float64(12.5), int(6), int(-7), int(8), float64(4.98), float64(-10.5), int(11), int(13), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(-19.929636667110636), float64(12.789370684596095), int(21), float64(-14.5)}, 1030)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), float64(2.5), float64(4.98)}, 290)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(15), int(16), int(17), int(-16), int(19)}, 1330)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(-25.57437550460835), float64(-5.6), int(-11)}, 121)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-4.032169929138715), float64(4.98), float64(-5.6), float64(4.98), int(-18), float64(2.5), float64(4.98)}, 290)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []any{int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), int(-12)}, 169)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []any{int(1), float64(2.5), int(-5), float64(-5.7603349349600625), int(7), float64(9.9), float64(9.9)}, 50)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []any{float64(4.5), int(12), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), int(11), float64(16.5), int(17), int(-21), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(-21)}, 972)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []any{float64(2.5), float64(3.7), int(-5), int(18), int(7), float64(10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(20), float64(20.2), float64(-10.221265044605552), float64(21.9), int(25), float64(-23.8), int(24), float64(3.389086184540945), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-18), int(-29), int(-5)}, 1299)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(3.7), int(-11), float64(-12.8), int(9), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), float64(9.9), int(-28), int(-29), int(26)}, 1116)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []any{int(11), int(12), int(12), int(-11), int(14), float64(2.4288142571092246), float64(-3.7), float64(4.98), float64(-5.6), float64(-3.7)}, 121)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []any{int(2), int(-12), int(24), float64(4.5), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(18), float64(9.1)}, 851)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(16), int(0), int(0), float64(-5.6), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(-10.5), int(-11), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(19), int(20), float64(20.2), float64(21.9), int(25), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-18), int(-29), int(-5)}, 1660)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []any{int(11), int(12), int(14), int(-11), int(-13), float64(13.562683430177183), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6)}, 121)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []any{int(1), int(3), int(5), int(7), int(9), int(11), int(13), int(11), int(17), int(19), int(11), int(1), int(1)}, 1349)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []any{int(1), int(0), int(2), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(-18), int(0), float64(22.5), int(9), int(-9), float64(7.8), int(-9), int(9), int(-2)}, 163)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []any{int(1), int(3), int(2), int(0), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), float64(7.8), int(-9)}, 91)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []any{int(1), int(3), int(8), int(5), int(7), int(10), int(9), int(13), int(15), int(14), int(17), int(19), int(15), int(19), int(5), int(15)}, 2045)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []any{int(1), int(3), int(2), int(-2), float64(4.3534083434836495), int(1), float64(4.5), float64(7.8), float64(-27.5), float64(-25.57437550460835), int(9)}, 92)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []any{int(2), float64(4.5), int(6), int(-7), int(16), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.8730635439027), int(17), int(18), float64(-15.3), int(-20), float64(18.350475735262307), int(21), float64(22.5), int(-7), int(6), int(21)}, 1292)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []any{int(1), float64(0.22835694276033647), int(-3), float64(2.5), float64(12.789370684596095), int(-5), float64(0.5), int(-16), int(14), float64(9.9), int(7)}, 50)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []any{float64(2.5), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-16), float64(21.9), int(-29)}, 674)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []any{float64(10.7), float64(12.5), float64(-15.2), float64(10.769195595573965), int(17), int(2), int(2)}, 289)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []any{int(-3), float64(2.5), int(-5), float64(10.5), int(1), float64(8.3), float64(9.9), int(-5), float64(20.2), float64(2.492435239536683), float64(2.5), float64(2.5)}, 1)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []any{int(3), int(3), float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), int(-20), float64(22.5), int(6), float64(-10.5), int(3)}, 437)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []any{int(-2), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-17), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-40.42942153118499), int(-29), int(-29), int(26), int(-16)}, 674)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []any{int(1), int(3), int(17), int(5), int(7), int(9), int(11), int(13), int(15), int(17), int(7)}, 1307)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []any{int(1), int(3), int(2), int(0), int(-3), int(5), float64(4.5), float64(7.8), int(9), int(-1), int(-9), float64(7.8)}, 116)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []any{int(2), int(5), int(7), int(12), int(11), int(13), int(15), int(16), int(17), int(19), int(9), int(13)}, 1489)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(6), int(25), int(26), float64(2.5), float64(19.2), int(-28), float64(20.2), int(-29), int(24)}, 1035)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []any{float64(3.7), int(-5), float64(-23.50074373671861), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), float64(20.2), int(25), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29)}, 1299)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []any{int(11), float64(12.789370684596095), int(12), int(-11), int(2), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.444953180705854)}, 121)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), int(-21), int(18), float64(19.2), int(-20), int(21), float64(22.5), int(11)}, 972)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []any{int(-12), int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98)}, 290)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []any{int(1), int(10), int(3), int(5), int(25), int(9), int(11), int(3), int(13), int(15), int(19), int(15)}, 1851)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []any{float64(10.7), float64(-13.76813776755044), float64(-5.5), float64(12.5), float64(-15.2), int(17), int(17)}, 578)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []any{int(1), int(10), int(3), int(5), int(25), int(9), int(11), int(3), int(13), int(15), int(19), int(15), int(19)}, 2212)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), float64(-14.5), int(16), float64(-15.2)}, 289)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []any{int(3), int(3), float64(4.5), int(-7), int(8), float64(9.1), float64(-10.221265044605552), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), float64(19.2), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []any{int(2), int(3), float64(4.5), int(6), int(-7), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-7), int(-20), float64(12.789370684596095), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []any{int(11), int(12), int(13), int(-11), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(-5.6), float64(4.98), float64(2.5), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []any{int(1), int(3), int(-3), int(0), int(-3), int(-2), float64(4.3534083434836495), float64(4.5), int(0), float64(7.8), int(9), int(-9), int(-10)}, 91)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []any{int(3), int(3), float64(4.5), int(-7), int(8), float64(5.672044621585341), float64(-10.221265044605552), int(11), int(12), int(-13), float64(-14.5), int(-15), float64(16.5), int(17), float64(19.2), int(-20), int(21), float64(22.5), int(6), float64(-10.5)}, 869)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(28.33716966602801), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []any{int(11), int(12), int(-11), int(-13), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98)}, 121)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []any{int(1), int(1), int(0), int(1), int(0), int(0), int(0), int(0), int(0)}, 3)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []any{int(11), int(-11), int(-13), int(-12), int(-13), float64(5.139015145161112), float64(2.5), float64(-3.7), float64(-4.85706789926375), float64(4.98), float64(-5.6), int(11), float64(5.139015145161112)}, 242)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []any{int(1), int(3), int(5), int(9), int(11), int(13), int(15), int(17), int(19), int(15)}, 1506)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []any{float64(-13.76813776755044), float64(10.769195595573965), float64(18.126384464325714), int(17)}, 289)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []any{int(11), float64(4.5), int(12), int(13), int(-11), int(-13), float64(-15.3), float64(4.98), float64(-5.6), float64(4.98), int(-13), float64(4.5), int(-13)}, 290)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), int(-13), float64(5.911489581635175), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []any{int(2), int(3), float64(4.5), int(6), int(-7), int(8), float64(9.1), float64(-10.5), int(11), int(12), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-20), float64(12.789370684596095), int(21), float64(22.5), int(-7), int(6), int(7), int(6)}, 909)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []any{int(11), int(12), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(4.98), int(-13)}, 290)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []any{float64(-5.783646293028745), int(11), int(12), int(12), int(13), int(-12), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), int(-11), float64(4.98), float64(-5.6), float64(6.339373449279431), float64(4.98), float64(4.98)}, 290)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []any{int(1), int(10), int(5), int(2), int(25), int(9), int(11), int(15), int(19)}, 1439)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []any{int(2), int(3), float64(4.5), int(6), int(-7), float64(9.1), float64(-10.5), int(11), int(12), float64(-13.667941545718316), int(-13), float64(-14.5), float64(16.5), int(17), int(18), float64(-15.3), int(-7), int(-20), float64(12.789370684596095), int(-14), int(21), float64(22.5)}, 860)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []any{int(1), int(3), int(17), int(5), int(7), int(11), int(13), int(17), int(6)}, 952)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []any{float64(10.7), float64(12.5), float64(-15.2), int(17), int(-1), float64(-14.5), int(0), float64(-15.2), float64(-14.5)}, 289)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26), int(26), int(19)}, 1396)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []any{float64(2.5), float64(3.7), int(-5), int(18), int(7), float64(10.5), float64(-12.8), int(-15), float64(-15.3), int(-16), int(-18), int(20), float64(20.2), float64(21.9), int(25), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(-18), int(-29), int(-5)}, 1299)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []any{int(11), int(13), int(14), float64(-15.3), int(-11), int(-13), float64(10.5), int(-12), int(-13), float64(2.5), float64(-12.8), float64(4.98), float64(-5.6)}, 290)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []any{int(1), int(3), int(2), int(0), int(-3), int(-1), float64(4.3534083434836495), float64(4.5), float64(7.8), int(9), int(-9), float64(7.8)}, 91)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []any{int(11), int(12), int(13), int(-11), int(-13), int(-12), float64(-5.444953180705854), int(-12), int(-13), float64(2.5), float64(-3.7), float64(4.98), float64(4.98), int(-13), float64(5.911489581635175), float64(-5.6), int(11)}, 411)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []any{float64(4.5), int(6), int(8), float64(9.1), float64(-10.5), int(12), int(12), int(-13), float64(-14.5), int(11), float64(16.5), int(17), int(-21), int(18), float64(19.2), int(-20), int(21), float64(22.5)}, 851)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []any{float64(2.5), float64(3.7), int(-5), int(-13), int(7), float64(10.5), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), float64(10.5), int(24), int(6), int(25), int(26), float64(-27.5), int(-28), int(-29), int(19)}, 1396)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []any{int(-2), int(-4), float64(3.7), int(-5), int(7), int(-11), float64(-12.8), int(-14), float64(-15.3), int(-16), int(-18), int(19), float64(20.2), float64(21.9), float64(-23.8), int(24), int(25), int(26), float64(-27.5), int(-28), int(-29), int(26)}, 1035)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
}
