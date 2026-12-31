package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	if result := SumToN(n); result != expected {
		t.Fatalf("case %d: SumToN(%d) = %d, expected %d", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 1, 1)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 6, 21)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 11, 66)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 30, 465)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 100, 5050)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 2, 3)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 3, 6)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 4, 10)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 7, 28)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 15, 120)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 20, 210)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 25, 325)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 50, 1275)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 75, 2850)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 1000, 500500)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 14, 105)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 5, 15)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 16, 136)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 26, 351)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 92, 4278)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 19, 190)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 93, 4371)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 94, 4465)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 999, 499500)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 51, 1326)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 17, 153)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 21, 231)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 22, 253)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 8, 36)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 74, 2775)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 52, 1378)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 23, 276)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 91, 4186)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 76, 2926)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 24, 300)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 90, 4095)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 18, 171)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 13, 91)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 27, 378)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 998, 498501)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 55, 1540)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 65, 2145)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 66, 2211)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 73, 2701)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 89, 4005)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 56, 1596)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 57, 1653)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 997, 497503)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 996, 496506)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 77, 3003)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 28, 406)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 87, 3828)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 88, 3916)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 72, 2628)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 54, 1485)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 53, 1431)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 86, 3741)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 85, 3655)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 78, 3081)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 67, 2278)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 29, 435)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 58, 1711)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 79, 3160)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 995, 495510)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 49, 1225)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 71, 2556)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 994, 494515)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 59, 1770)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 37, 703)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 80, 3240)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 48, 1176)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 47, 1128)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 38, 741)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 64, 2080)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 60, 1830)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 992, 492528)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 40, 820)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 993, 493521)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 81, 3321)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 12, 78)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 84, 3570)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 39, 780)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 9, 45)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 63, 2016)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 10, 55)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 83, 3486)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 62, 1953)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 991, 491536)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 61, 1891)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 36, 666)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 45, 1035)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 35, 630)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 68, 2346)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 990, 490545)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 1001, 501501)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 69, 2415)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 95, 4560)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 34, 595)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 70, 2485)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 96, 4656)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 1000000, 500000500000)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 500000, 125000250000)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 532178, 141606977931)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 215, 23220)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 217, 23653)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 214, 23005)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 216, 23436)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 499998, 124999250001)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 532179, 141607510110)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 499995, 124997750010)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 213, 22791)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 499997, 124998750003)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 499999, 124999750000)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 43, 946)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 212, 22578)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 532177, 141606445753)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 499996, 124998250006)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 999999, 499999500000)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 500001, 125000750001)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 499994, 124997250015)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 1000001, 500001500001)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 532180, 141608042290)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 999998, 499998500001)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 44, 990)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 532181, 141608574471)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 500002, 125001250003)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 42, 903)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 1000002, 500002500003)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 999997, 499997500003)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 218, 23871)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 532182, 141609106653)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 1000003, 500003500006)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 46, 1081)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 1000004, 500004500010)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 41, 861)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 211, 22366)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 999996, 499996500006)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 532176, 141605913576)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 219, 24090)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 220, 24310)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 500003, 125001750006)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 532183, 141609638836)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 499993, 124996750021)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 532184, 141610171020)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 532175, 141605381400)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 500004, 125002250010)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 1002, 502503)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 532174, 141604849225)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 210, 22155)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 209, 21945)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 499992, 124996250028)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 532173, 141604317051)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 1003, 503506)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 532185, 141610703205)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 221, 24531)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 82, 3403)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 1000005, 500005500015)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 1000006, 500006500021)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 1004, 504510)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 1005, 505515)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
}
